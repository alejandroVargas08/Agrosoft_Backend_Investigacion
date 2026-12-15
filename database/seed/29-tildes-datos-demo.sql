-- ============================================================================
--  AgroSoft - Tildes en los datos de demostracion
--  Proyecto formativo SENA - Juan David Perdomo Valencia
-- ============================================================================
--  QUE HACE
--  Los seeds se escribieron sin tildes (PowerShell 5 las danaba). Este script
--  recorre los textos que se ven en pantalla (nombres, descripciones, notas,
--  mensajes...) y cambia palabra por palabra: cafe -> cafe con tilde,
--  aplicacion -> aplicacion con tilde, manana -> manana con enie, etc.
--  Solo cambia palabras completas y deja intactos estados, tipos, correos y
--  sensores. Se puede correr varias veces. Solo ASCII: las tildes van U&.
-- ============================================================================
SET timezone = 'America/Bogota';

CREATE OR REPLACE FUNCTION pg_temp.con_tildes(t text) RETURNS text AS $f$
DECLARE r text := t;
BEGIN
    IF r IS NULL THEN RETURN NULL; END IF;
    r := regexp_replace(r, '\mcafe\M', U&'caf\00E9', 'g');
    r := regexp_replace(r, '\mCafe\M', U&'Caf\00E9', 'g');
    r := regexp_replace(r, '\mplatano\M', U&'pl\00E1tano', 'g');
    r := regexp_replace(r, '\mPlatano\M', U&'Pl\00E1tano', 'g');
    r := regexp_replace(r, '\mharton\M', U&'hart\00F3n', 'g');
    r := regexp_replace(r, '\mHarton\M', U&'Hart\00F3n', 'g');
    r := regexp_replace(r, '\morganico\M', U&'org\00E1nico', 'g');
    r := regexp_replace(r, '\mOrganico\M', U&'Org\00E1nico', 'g');
    r := regexp_replace(r, '\morganica\M', U&'org\00E1nica', 'g');
    r := regexp_replace(r, '\mOrganica\M', U&'Org\00E1nica', 'g');
    r := regexp_replace(r, '\mguadana\M', U&'guada\00F1a', 'g');
    r := regexp_replace(r, '\mGuadana\M', U&'Guada\00F1a', 'g');
    r := regexp_replace(r, '\mguadanas\M', U&'guada\00F1as', 'g');
    r := regexp_replace(r, '\mGuadanas\M', U&'Guada\00F1as', 'g');
    r := regexp_replace(r, '\mguadanear\M', U&'guada\00F1ar', 'g');
    r := regexp_replace(r, '\mGuadanear\M', U&'Guada\00F1ar', 'g');
    r := regexp_replace(r, '\maplicacion\M', U&'aplicaci\00F3n', 'g');
    r := regexp_replace(r, '\mAplicacion\M', U&'Aplicaci\00F3n', 'g');
    r := regexp_replace(r, '\mfertilizacion\M', U&'fertilizaci\00F3n', 'g');
    r := regexp_replace(r, '\mFertilizacion\M', U&'Fertilizaci\00F3n', 'g');
    r := regexp_replace(r, '\mformacion\M', U&'formaci\00F3n', 'g');
    r := regexp_replace(r, '\mFormacion\M', U&'Formaci\00F3n', 'g');
    r := regexp_replace(r, '\mrecoleccion\M', U&'recolecci\00F3n', 'g');
    r := regexp_replace(r, '\mRecoleccion\M', U&'Recolecci\00F3n', 'g');
    r := regexp_replace(r, '\marbol\M', U&'\00E1rbol', 'g');
    r := regexp_replace(r, '\mArbol\M', U&'\00C1rbol', 'g');
    r := regexp_replace(r, '\marboles\M', U&'\00E1rboles', 'g');
    r := regexp_replace(r, '\mArboles\M', U&'\00C1rboles', 'g');
    r := regexp_replace(r, '\mdias\M', U&'d\00EDas', 'g');
    r := regexp_replace(r, '\mDias\M', U&'D\00EDas', 'g');
    r := regexp_replace(r, '\mmanana\M', U&'ma\00F1ana', 'g');
    r := regexp_replace(r, '\mManana\M', U&'Ma\00F1ana', 'g');
    r := regexp_replace(r, '\mestan\M', U&'est\00E1n', 'g');
    r := regexp_replace(r, '\mEstan\M', U&'Est\00E1n', 'g');
    r := regexp_replace(r, '\msegun\M', U&'seg\00FAn', 'g');
    r := regexp_replace(r, '\mSegun\M', U&'Seg\00FAn', 'g');
    r := regexp_replace(r, '\mlimite\M', U&'l\00EDmite', 'g');
    r := regexp_replace(r, '\mLimite\M', U&'L\00EDmite', 'g');
    r := regexp_replace(r, '\mmovio\M', U&'movi\00F3', 'g');
    r := regexp_replace(r, '\mMovio\M', U&'Movi\00F3', 'g');
    r := regexp_replace(r, '\mbujia\M', U&'buj\00EDa', 'g');
    r := regexp_replace(r, '\mBujia\M', U&'Buj\00EDa', 'g');
    r := regexp_replace(r, '\mexportacion\M', U&'exportaci\00F3n', 'g');
    r := regexp_replace(r, '\mExportacion\M', U&'Exportaci\00F3n', 'g');
    r := regexp_replace(r, '\multimo\M', U&'\00FAltimo', 'g');
    r := regexp_replace(r, '\mUltimo\M', U&'\00DAltimo', 'g');
    r := regexp_replace(r, '\multima\M', U&'\00FAltima', 'g');
    r := regexp_replace(r, '\mUltima\M', U&'\00DAltima', 'g');
    r := regexp_replace(r, '\mtuberculo\M', U&'tub\00E9rculo', 'g');
    r := regexp_replace(r, '\mTuberculo\M', U&'Tub\00E9rculo', 'g');
    r := regexp_replace(r, '\mtuberculos\M', U&'tub\00E9rculos', 'g');
    r := regexp_replace(r, '\mTuberculos\M', U&'Tub\00E9rculos', 'g');
    r := regexp_replace(r, '\msistemico\M', U&'sist\00E9mico', 'g');
    r := regexp_replace(r, '\mSistemico\M', U&'Sist\00E9mico', 'g');
    r := regexp_replace(r, '\mventilacion\M', U&'ventilaci\00F3n', 'g');
    r := regexp_replace(r, '\mVentilacion\M', U&'Ventilaci\00F3n', 'g');
    r := regexp_replace(r, '\maspersion\M', U&'aspersi\00F3n', 'g');
    r := regexp_replace(r, '\mAspersion\M', U&'Aspersi\00F3n', 'g');
    r := regexp_replace(r, '\mrotacion\M', U&'rotaci\00F3n', 'g');
    r := regexp_replace(r, '\mRotacion\M', U&'Rotaci\00F3n', 'g');
    r := regexp_replace(r, '\mperdida\M', U&'p\00E9rdida', 'g');
    r := regexp_replace(r, '\mPerdida\M', U&'P\00E9rdida', 'g');
    r := regexp_replace(r, '\mperdidas\M', U&'p\00E9rdidas', 'g');
    r := regexp_replace(r, '\mPerdidas\M', U&'P\00E9rdidas', 'g');
    r := regexp_replace(r, '\meconomico\M', U&'econ\00F3mico', 'g');
    r := regexp_replace(r, '\mEconomico\M', U&'Econ\00F3mico', 'g');
    r := regexp_replace(r, '\mepoca\M', U&'\00E9poca', 'g');
    r := regexp_replace(r, '\mEpoca\M', U&'\00C9poca', 'g');
    r := regexp_replace(r, '\minfestacion\M', U&'infestaci\00F3n', 'g');
    r := regexp_replace(r, '\mInfestacion\M', U&'Infestaci\00F3n', 'g');
    r := regexp_replace(r, '\mproduccion\M', U&'producci\00F3n', 'g');
    r := regexp_replace(r, '\mProduccion\M', U&'Producci\00F3n', 'g');
    r := regexp_replace(r, '\minspeccion\M', U&'inspecci\00F3n', 'g');
    r := regexp_replace(r, '\mInspeccion\M', U&'Inspecci\00F3n', 'g');
    r := regexp_replace(r, '\mrevision\M', U&'revisi\00F3n', 'g');
    r := regexp_replace(r, '\mRevision\M', U&'Revisi\00F3n', 'g');
    r := regexp_replace(r, '\minformacion\M', U&'informaci\00F3n', 'g');
    r := regexp_replace(r, '\mInformacion\M', U&'Informaci\00F3n', 'g');
    r := regexp_replace(r, '\mobservacion\M', U&'observaci\00F3n', 'g');
    r := regexp_replace(r, '\mObservacion\M', U&'Observaci\00F3n', 'g');
    r := regexp_replace(r, '\mevaluacion\M', U&'evaluaci\00F3n', 'g');
    r := regexp_replace(r, '\mEvaluacion\M', U&'Evaluaci\00F3n', 'g');
    r := regexp_replace(r, '\mnutricion\M', U&'nutrici\00F3n', 'g');
    r := regexp_replace(r, '\mNutricion\M', U&'Nutrici\00F3n', 'g');
    r := regexp_replace(r, '\mpreparacion\M', U&'preparaci\00F3n', 'g');
    r := regexp_replace(r, '\mPreparacion\M', U&'Preparaci\00F3n', 'g');
    r := regexp_replace(r, '\macaros\M', U&'\00E1caros', 'g');
    r := regexp_replace(r, '\mAcaros\M', U&'\00C1caros', 'g');
    r := regexp_replace(r, '\mdanan\M', U&'da\00F1an', 'g');
    r := regexp_replace(r, '\mDanan\M', U&'Da\00F1an', 'g');
    r := regexp_replace(r, '\mtambien\M', U&'tambi\00E9n', 'g');
    r := regexp_replace(r, '\mTambien\M', U&'Tambi\00E9n', 'g');
    r := regexp_replace(r, '\mademas\M', U&'adem\00E1s', 'g');
    r := regexp_replace(r, '\mAdemas\M', U&'Adem\00E1s', 'g');
    r := regexp_replace(r, '\mdespues\M', U&'despu\00E9s', 'g');
    r := regexp_replace(r, '\mDespues\M', U&'Despu\00E9s', 'g');
    r := regexp_replace(r, '\mrapido\M', U&'r\00E1pido', 'g');
    r := regexp_replace(r, '\mRapido\M', U&'R\00E1pido', 'g');
    r := regexp_replace(r, '\mrapida\M', U&'r\00E1pida', 'g');
    r := regexp_replace(r, '\mRapida\M', U&'R\00E1pida', 'g');
    r := regexp_replace(r, '\mhumedo\M', U&'h\00FAmedo', 'g');
    r := regexp_replace(r, '\mHumedo\M', U&'H\00FAmedo', 'g');
    r := regexp_replace(r, '\mhumeda\M', U&'h\00FAmeda', 'g');
    r := regexp_replace(r, '\mHumeda\M', U&'H\00FAmeda', 'g');
    r := regexp_replace(r, '\mquimico\M', U&'qu\00EDmico', 'g');
    r := regexp_replace(r, '\mQuimico\M', U&'Qu\00EDmico', 'g');
    r := regexp_replace(r, '\mquimicos\M', U&'qu\00EDmicos', 'g');
    r := regexp_replace(r, '\mQuimicos\M', U&'Qu\00EDmicos', 'g');
    r := regexp_replace(r, '\mbiologico\M', U&'biol\00F3gico', 'g');
    r := regexp_replace(r, '\mBiologico\M', U&'Biol\00F3gico', 'g');
    r := regexp_replace(r, '\mmetodo\M', U&'m\00E9todo', 'g');
    r := regexp_replace(r, '\mMetodo\M', U&'M\00E9todo', 'g');
    r := regexp_replace(r, '\marea\M', U&'\00E1rea', 'g');
    r := regexp_replace(r, '\mArea\M', U&'\00C1rea', 'g');
    r := regexp_replace(r, '\mareas\M', U&'\00E1reas', 'g');
    r := regexp_replace(r, '\mAreas\M', U&'\00C1reas', 'g');
    r := regexp_replace(r, '\mano\M', U&'a\00F1o', 'g');
    r := regexp_replace(r, '\mAno\M', U&'A\00F1o', 'g');
    r := regexp_replace(r, '\manos\M', U&'a\00F1os', 'g');
    r := regexp_replace(r, '\mAnos\M', U&'A\00F1os', 'g');
    r := regexp_replace(r, '\mpequeno\M', U&'peque\00F1o', 'g');
    r := regexp_replace(r, '\mPequeno\M', U&'Peque\00F1o', 'g');
    r := regexp_replace(r, '\mpequena\M', U&'peque\00F1a', 'g');
    r := regexp_replace(r, '\mPequena\M', U&'Peque\00F1a', 'g');
    r := regexp_replace(r, '\mdeteccion\M', U&'detecci\00F3n', 'g');
    r := regexp_replace(r, '\mDeteccion\M', U&'Detecci\00F3n', 'g');
    r := regexp_replace(r, '\mmedicion\M', U&'medici\00F3n', 'g');
    r := regexp_replace(r, '\mMedicion\M', U&'Medici\00F3n', 'g');
    r := regexp_replace(r, '\mmaquina\M', U&'m\00E1quina', 'g');
    r := regexp_replace(r, '\mMaquina\M', U&'M\00E1quina', 'g');
    r := regexp_replace(r, '\mbascula\M', U&'b\00E1scula', 'g');
    r := regexp_replace(r, '\mBascula\M', U&'B\00E1scula', 'g');
    r := regexp_replace(r, '\mfumigacion\M', U&'fumigaci\00F3n', 'g');
    r := regexp_replace(r, '\mFumigacion\M', U&'Fumigaci\00F3n', 'g');
    r := regexp_replace(r, '\mproteccion\M', U&'protecci\00F3n', 'g');
    r := regexp_replace(r, '\mProteccion\M', U&'Protecci\00F3n', 'g');
    r := regexp_replace(r, '\mestacion\M', U&'estaci\00F3n', 'g');
    r := regexp_replace(r, '\mEstacion\M', U&'Estaci\00F3n', 'g');
    r := regexp_replace(r, '\mcamara\M', U&'c\00E1mara', 'g');
    r := regexp_replace(r, '\mCamara\M', U&'C\00E1mara', 'g');
    r := regexp_replace(r, '\manalisis\M', U&'an\00E1lisis', 'g');
    r := regexp_replace(r, '\mAnalisis\M', U&'An\00E1lisis', 'g');
    r := regexp_replace(r, '\mvegetacion\M', U&'vegetaci\00F3n', 'g');
    r := regexp_replace(r, '\mVegetacion\M', U&'Vegetaci\00F3n', 'g');
    r := regexp_replace(r, '\mpractica\M', U&'pr\00E1ctica', 'g');
    r := regexp_replace(r, '\mPractica\M', U&'Pr\00E1ctica', 'g');
    r := regexp_replace(r, '\mtecnico\M', U&'t\00E9cnico', 'g');
    r := regexp_replace(r, '\mTecnico\M', U&'T\00E9cnico', 'g');
    r := regexp_replace(r, '\magronomo\M', U&'agr\00F3nomo', 'g');
    r := regexp_replace(r, '\mAgronomo\M', U&'Agr\00F3nomo', 'g');
    r := regexp_replace(r, '\mvia\M', U&'v\00EDa', 'g');
    r := regexp_replace(r, '\mVia\M', U&'V\00EDa', 'g');
    r := regexp_replace(r, '\mregion\M', U&'regi\00F3n', 'g');
    r := regexp_replace(r, '\mRegion\M', U&'Regi\00F3n', 'g');
    r := regexp_replace(r, '\mtelefono\M', U&'tel\00E9fono', 'g');
    r := regexp_replace(r, '\mTelefono\M', U&'Tel\00E9fono', 'g');
    r := regexp_replace(r, '\mdireccion\M', U&'direcci\00F3n', 'g');
    r := regexp_replace(r, '\mDireccion\M', U&'Direcci\00F3n', 'g');
    r := regexp_replace(r, '\mnumero\M', U&'n\00FAmero', 'g');
    r := regexp_replace(r, '\mNumero\M', U&'N\00FAmero', 'g');
    r := regexp_replace(r, '\mcodigo\M', U&'c\00F3digo', 'g');
    r := regexp_replace(r, '\mCodigo\M', U&'C\00F3digo', 'g');
    r := regexp_replace(r, '\mcredito\M', U&'cr\00E9dito', 'g');
    r := regexp_replace(r, '\mCredito\M', U&'Cr\00E9dito', 'g');
    r := regexp_replace(r, '\mtransaccion\M', U&'transacci\00F3n', 'g');
    r := regexp_replace(r, '\mTransaccion\M', U&'Transacci\00F3n', 'g');
    r := regexp_replace(r, '\mfacturacion\M', U&'facturaci\00F3n', 'g');
    r := regexp_replace(r, '\mFacturacion\M', U&'Facturaci\00F3n', 'g');
    r := regexp_replace(r, '\mcondicion\M', U&'condici\00F3n', 'g');
    r := regexp_replace(r, '\mCondicion\M', U&'Condici\00F3n', 'g');
    r := regexp_replace(r, '\moperacion\M', U&'operaci\00F3n', 'g');
    r := regexp_replace(r, '\mOperacion\M', U&'Operaci\00F3n', 'g');
    r := regexp_replace(r, '\msituacion\M', U&'situaci\00F3n', 'g');
    r := regexp_replace(r, '\mSituacion\M', U&'Situaci\00F3n', 'g');
    r := regexp_replace(r, '\mminimo\M', U&'m\00EDnimo', 'g');
    r := regexp_replace(r, '\mMinimo\M', U&'M\00EDnimo', 'g');
    r := regexp_replace(r, '\mmaximo\M', U&'m\00E1ximo', 'g');
    r := regexp_replace(r, '\mMaximo\M', U&'M\00E1ximo', 'g');
    r := regexp_replace(r, '\msolucion\M', U&'soluci\00F3n', 'g');
    r := regexp_replace(r, '\mSolucion\M', U&'Soluci\00F3n', 'g');
    r := regexp_replace(r, '\mdistribucion\M', U&'distribuci\00F3n', 'g');
    r := regexp_replace(r, '\mDistribucion\M', U&'Distribuci\00F3n', 'g');
    r := regexp_replace(r, '\mcomun\M', U&'com\00FAn', 'g');
    r := regexp_replace(r, '\mComun\M', U&'Com\00FAn', 'g');
    r := regexp_replace(r, '\mfacil\M', U&'f\00E1cil', 'g');
    r := regexp_replace(r, '\mFacil\M', U&'F\00E1cil', 'g');
    r := regexp_replace(r, '\mdificil\M', U&'dif\00EDcil', 'g');
    r := regexp_replace(r, '\mDificil\M', U&'Dif\00EDcil', 'g');
    r := regexp_replace(r, '\mcancelo\M', U&'cancel\00F3', 'g');
    r := regexp_replace(r, '\mCancelo\M', U&'Cancel\00F3', 'g');
    r := regexp_replace(r, '\mtermino\M', U&'termin\00F3', 'g');
    r := regexp_replace(r, '\mTermino\M', U&'Termin\00F3', 'g');
    r := regexp_replace(r, '\mreviso\M', U&'revis\00F3', 'g');
    r := regexp_replace(r, '\mReviso\M', U&'Revis\00F3', 'g');
    r := regexp_replace(r, '\mentrego\M', U&'entreg\00F3', 'g');
    r := regexp_replace(r, '\mEntrego\M', U&'Entreg\00F3', 'g');
    r := regexp_replace(r, '\mreporto\M', U&'report\00F3', 'g');
    r := regexp_replace(r, '\mReporto\M', U&'Report\00F3', 'g');
    r := regexp_replace(r, '\maprobo\M', U&'aprob\00F3', 'g');
    r := regexp_replace(r, '\mAprobo\M', U&'Aprob\00F3', 'g');
    r := regexp_replace(r, '\masigno\M', U&'asign\00F3', 'g');
    r := regexp_replace(r, '\mAsigno\M', U&'Asign\00F3', 'g');
    r := regexp_replace(r, '\mcosecho\M', U&'cosech\00F3', 'g');
    r := regexp_replace(r, '\mCosecho\M', U&'Cosech\00F3', 'g');
    r := regexp_replace(r, '\minstalacion\M', U&'instalaci\00F3n', 'g');
    r := regexp_replace(r, '\mInstalacion\M', U&'Instalaci\00F3n', 'g');
    r := regexp_replace(r, '\mcalibracion\M', U&'calibraci\00F3n', 'g');
    r := regexp_replace(r, '\mCalibracion\M', U&'Calibraci\00F3n', 'g');
    r := regexp_replace(r, '\mreparacion\M', U&'reparaci\00F3n', 'g');
    r := regexp_replace(r, '\mReparacion\M', U&'Reparaci\00F3n', 'g');
    r := regexp_replace(r, '\mcientifico\M', U&'cient\00EDfico', 'g');
    r := regexp_replace(r, '\mCientifico\M', U&'Cient\00EDfico', 'g');
    r := regexp_replace(r, '\menves\M', U&'env\00E9s', 'g');
    r := regexp_replace(r, '\mEnves\M', U&'Env\00E9s', 'g');
    r := regexp_replace(r, '\mcaida\M', U&'ca\00EDda', 'g');
    r := regexp_replace(r, '\mCaida\M', U&'Ca\00EDda', 'g');
    r := regexp_replace(r, '\mcenicafe\M', U&'Cenicaf\00E9', 'g');
    r := regexp_replace(r, '\mCenicafe\M', U&'Cenicaf\00E9', 'g');
    r := regexp_replace(r, '\mmomificacion\M', U&'momificaci\00F3n', 'g');
    r := regexp_replace(r, '\mMomificacion\M', U&'Momificaci\00F3n', 'g');
    r := regexp_replace(r, '\mmonticulo\M', U&'mont\00EDculo', 'g');
    r := regexp_replace(r, '\mMonticulo\M', U&'Mont\00EDculo', 'g');
    r := regexp_replace(r, '\mmonticulos\M', U&'mont\00EDculos', 'g');
    r := regexp_replace(r, '\mMonticulos\M', U&'Mont\00EDculos', 'g');
    r := regexp_replace(r, '\mjovenes\M', U&'j\00F3venes', 'g');
    r := regexp_replace(r, '\mJovenes\M', U&'J\00F3venes', 'g');
    r := regexp_replace(r, '\mnitrogeno\M', U&'nitr\00F3geno', 'g');
    r := regexp_replace(r, '\mNitrogeno\M', U&'Nitr\00F3geno', 'g');
    r := regexp_replace(r, '\mrecien\M', U&'reci\00E9n', 'g');
    r := regexp_replace(r, '\mRecien\M', U&'Reci\00E9n', 'g');
    r := regexp_replace(r, '\mpolinizacion\M', U&'polinizaci\00F3n', 'g');
    r := regexp_replace(r, '\mPolinizacion\M', U&'Polinizaci\00F3n', 'g');
    r := regexp_replace(r, '\mrazon\M', U&'raz\00F3n', 'g');
    r := regexp_replace(r, '\mRazon\M', U&'Raz\00F3n', 'g');
    r := regexp_replace(r, '\mguia\M', U&'gu\00EDa', 'g');
    r := regexp_replace(r, '\mGuia\M', U&'Gu\00EDa', 'g');
    r := regexp_replace(r, '\mmetodos\M', U&'m\00E9todos', 'g');
    r := regexp_replace(r, '\mMetodos\M', U&'M\00E9todos', 'g');
    r := regexp_replace(r, '\mlogistica\M', U&'log\00EDstica', 'g');
    r := regexp_replace(r, '\mLogistica\M', U&'Log\00EDstica', 'g');
    r := regexp_replace(r, '\munico\M', U&'\00FAnico', 'g');
    r := regexp_replace(r, '\mUnico\M', U&'\00DAnico', 'g');
    r := regexp_replace(r, '\munica\M', U&'\00FAnica', 'g');
    r := regexp_replace(r, '\mUnica\M', U&'\00DAnica', 'g');
    r := regexp_replace(r, '\mdano\M', U&'da\00F1o', 'g');
    r := regexp_replace(r, '\mDano\M', U&'Da\00F1o', 'g');
    r := regexp_replace(r, '\mdanos\M', U&'da\00F1os', 'g');
    r := regexp_replace(r, '\mDanos\M', U&'Da\00F1os', 'g');
    r := regexp_replace(r, '\msenal\M', U&'se\00F1al', 'g');
    r := regexp_replace(r, '\mSenal\M', U&'Se\00F1al', 'g');
    r := regexp_replace(r, '\msenales\M', U&'se\00F1ales', 'g');
    r := regexp_replace(r, '\mSenales\M', U&'Se\00F1ales', 'g');
    r := regexp_replace(r, '\multimos\M', U&'\00FAltimos', 'g');
    r := regexp_replace(r, '\mUltimos\M', U&'\00DAltimos', 'g');
    r := regexp_replace(r, '\mbasica\M', U&'b\00E1sica', 'g');
    r := regexp_replace(r, '\mBasica\M', U&'B\00E1sica', 'g');
    r := regexp_replace(r, '\mbasico\M', U&'b\00E1sico', 'g');
    r := regexp_replace(r, '\mBasico\M', U&'B\00E1sico', 'g');
    r := regexp_replace(r, '\mhidrico\M', U&'h\00EDdrico', 'g');
    r := regexp_replace(r, '\mHidrico\M', U&'H\00EDdrico', 'g');
    r := regexp_replace(r, '\mtermico\M', U&'t\00E9rmico', 'g');
    r := regexp_replace(r, '\mTermico\M', U&'T\00E9rmico', 'g');
    r := regexp_replace(r, '\mfotosintesis\M', U&'fotos\00EDntesis', 'g');
    r := regexp_replace(r, '\mFotosintesis\M', U&'Fotos\00EDntesis', 'g');
    r := regexp_replace(r, '\mraiz\M', U&'ra\00EDz', 'g');
    r := regexp_replace(r, '\mRaiz\M', U&'Ra\00EDz', 'g');
    r := regexp_replace(r, '\mraices\M', U&'ra\00EDces', 'g');
    r := regexp_replace(r, '\mRaices\M', U&'Ra\00EDces', 'g');
    r := regexp_replace(r, '\mfrio\M', U&'fr\00EDo', 'g');
    r := regexp_replace(r, '\mFrio\M', U&'Fr\00EDo', 'g');
    r := regexp_replace(r, '\mfrios\M', U&'fr\00EDos', 'g');
    r := regexp_replace(r, '\mFrios\M', U&'Fr\00EDos', 'g');
    RETURN r;
END $f$ LANGUAGE plpgsql IMMUTABLE;

DO $$
DECLARE
    c record;
    n bigint;
    total bigint := 0;
BEGIN
    FOR c IN
        SELECT table_name, column_name
          FROM information_schema.columns
         WHERE table_schema = 'public'
           AND data_type IN ('text', 'character varying')
           AND table_name IN ('cultivos', 'lotes', 'sublotes', 'productos_agro', 'insumos', 'almacenes', 'categorias',
                              'actividades', 'actividad_asignaciones', 'actividad_evidencias', 'notificaciones', 'novedades',
                              'incidencias', 'tratamientos', 'clientes', 'ventas', 'finanzas', 'lotes_produccion',
                              'movimientos_inventario', 'drone_vuelos', 'herramientas', 'unidades_productivas')
           AND column_name IN ('nombre', 'nombreCultivo', 'descripcion', 'notas', 'titulo', 'mensaje', 'observaciones',
                               'detalle', 'comentario', 'comentarios', 'motivo', 'contenido', 'direccion', 'ubicacion',
                               'novedad', 'resultado', 'retroalimentacion', 'motivo_devolucion', 'descripcion_problema')
    LOOP
        EXECUTE format('UPDATE %I SET %I = pg_temp.con_tildes(%I) WHERE %I IS DISTINCT FROM pg_temp.con_tildes(%I)',
                       c.table_name, c.column_name, c.column_name, c.column_name, c.column_name);
        GET DIAGNOSTICS n = ROW_COUNT;
        IF n > 0 THEN
            RAISE NOTICE '%.%: % filas', c.table_name, c.column_name, n;
            total := total + n;
        END IF;
    END LOOP;
    RAISE NOTICE 'Listo: % textos corregidos.', total;
END $$;

SELECT "nombreCultivo" FROM cultivos ORDER BY id;
SELECT nombre FROM insumos ORDER BY id;
