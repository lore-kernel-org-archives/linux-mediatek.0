Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AACF606A325
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 15:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uACFC09q;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=XALhI224;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=LVVTfTys
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+q7d9oof9AMkRcEuzWJ0G882kPfGagZWVvU/YP2gJwc=; b=uACFC09qEACsLqmthF7mzeFGUa
	4Bg8eRxq7HyPZN8UvYHDm1+VKllcwBQu5vewj+wpJPaYIPD8NqiN97DosJIiKcZT5SUwpoWshB3wO
	6MlPhMyaAt4gzOZ+8t2fIRU5s2V6AHdHMuuU9a4hGXUyBu9PhgVV4lEqFk6FXQ8jmYNWU5Ag7JxQt
	RVJR2lZVjMBJb9d09iysO6EmAdmvBG+k0TgMlpi+zJ60hSx8A1Gld+F2Hi7e2x5pC/yeoyEn7uXVO
	+2h/43TLFvVsPJAhrSUBGVt4mND1EYEUzTMqSNujULk2VnP0zN37YNc11lBWB7vsE6sBwx/MOucD/
	aPlFtmgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYm5t-0000000BvR3-0NY2;
	Wed, 02 Dec 2026 15:18:05 +0000
Received: from mailgw01.mediatek.com ([216.200.240.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYm5q-0000000BvQ8-19uS;
	Wed, 02 Dec 2026 15:18:03 +0000
X-UUID: 8e68ea7eee6311f1a36277631523a8d6-20261202
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=+q7d9oof9AMkRcEuzWJ0G882kPfGagZWVvU/YP2gJwc=;
	b=XALhI224IKrWsJZZCPgo/LBG4Twrk9TEXMg1n5Ov9AkaSV1C7gjd8L4oj6exQ2qxP89WOS2x03epCXFWqAlJcr3cBHJ0kMVDmBQv6LWf+P5jrH49XujHY94b9YOQb/UyQXfmK1A+n6ljgVkjduMzF+6Nqsb8SVdbb0hO/jnsxRE=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:80f36dc7-39b5-4c13-8da1-dd0fbbe84230,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:7a75a631-f289-4656-bb36-27baf4489f11,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|836|865|888|898,TC:-5,
	Content:0|15|50|99,EDM:-3,IP:nil,URL:99|1,File:130,RT:0,Bulk:nil,QS:nil,BE
	C:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 8e68ea7eee6311f1a36277631523a8d6-20261202
Received: from mtkmbs13n1.mediatek.inc [(172.21.101.193)] by mailgw01.mediatek.com
	(envelope-from <jason-jh.lin@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1996302674; Wed, 02 Dec 2026 08:17:58 -0700
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 23:17:55 +0800
Received: from SG2PR04CU009.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Wed, 2 Dec 2026 23:17:55 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NE1rLe8nb0/tJBhsyGQWHVZLRTg90/kcuMRdadZCfZqX3Gb7ke+lwZWllg3pZbOAYJBGF4Qiy+E0Sg2Wd4F36dEDJXNEVi5bcLxfhNaAB3Nr0bB0LU/iKRcF6YPtkc8LVuHPtT+ubsSBDFZoeVPz/N4PpUNbp2mWMacMlYySjbzfc4j8/es02tvvLOG9HjwRq//PZaF8Q18IYHvlyZ9bAJUIGpQ6GARuMn97iDbw4OJ/XuPQz2kVenlcek2mlGCXcCGDal1HCzQnRZ22zqtIxgBT2K2lb3Z8gRL7YBzD/UtByjByvizMepgKnm1+o7AN+7W+4v106dqD0QqjxR0EBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+q7d9oof9AMkRcEuzWJ0G882kPfGagZWVvU/YP2gJwc=;
 b=nVaoNgc8Dhgz73LTuUTOTT5AeRgPu/ZyCovXKumBJvcqqazE7D178X9ryv/H5iDAiDf5BuCAacuOmGMOQYMMVEZs0c1o4Bnl6eR9D1v4RNYJUJTFyy1JzYu1zypatrV9GtYfMwlg8KAtL+JqDWvkjwMvagqO2dalTK0k+MVYaiq+o5KwM3PUXeTJOmexkcayrS2ymXeMgMuR3W1+DdADqwybYqF8yL5V8EZNTqDW2xDljxrKr0JEXi2kqsC4GocHlqijGM++J7I2wU1DGzxdBJJ5J5A2s0eehcUv0ecekpiVOgih3wBforV5Sz90kTN59F16edTWmstxw8MwZ2ZuCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+q7d9oof9AMkRcEuzWJ0G882kPfGagZWVvU/YP2gJwc=;
 b=LVVTfTysJk2I8y/IBfL6cWabrtvpcZ0/L8aIpfpgOxAbSPpL1AwvjRwTOmEPodM9S3XLJ1Q71ImpzNmN+AP6G6zF8EQ2KLIhrN1aWChGNEuYuGZq+rVTrBREQYwHqixdCbCSgkfJcccpnAZ8m90SYFBhC/U7ui5ladEKmFmp8qI=
Received: from SETPR03MB10564.apcprd03.prod.outlook.com (2603:1096:101:316::7)
 by OSNPR03MB9797.apcprd03.prod.outlook.com with HTTP via P2P; Wed, 2 Dec 2026
 15:17:51 +0000
Received: from SETPR03MB10564.apcprd03.prod.outlook.com
 ([fe80::9b45:ef7d:a5fa:c791]) by SETPR03MB10564.apcprd03.prod.outlook.com
 ([fe80::9b45:ef7d:a5fa:c791%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 15:17:51 +0000
From: =?utf-8?B?SmFzb24tSkggTGluICjmnpfnnb/npaUp?= <Jason-JH.Lin@mediatek.com>
To: "fshao@chromium.org" <fshao@chromium.org>, "rva333@protonmail.com"
	<rva333@protonmail.com>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"chunkuang.hu@kernel.org" <chunkuang.hu@kernel.org>,
	Project_Global_Chrome_Upstream_Group
	<Project_Global_Chrome_Upstream_Group@mediatek.com>, "AngeloGioacchino Del
 Regno" <angelogioacchino.delregno@collabora.com>,
	=?utf-8?B?WmktaGFvIEh1YW5nICjpu4PmopPosaop?= <Zi-hao.Huang@mediatek.com>,
	=?utf-8?B?UGF1bC1wbCBDaGVuICjpmbPmn4/pnJYp?= <Paul-pl.Chen@mediatek.com>,
	"jassisinghbrar@gmail.com" <jassisinghbrar@gmail.com>, "wenst@chromium.org"
	<wenst@chromium.org>, "matthias.bgg@gmail.com" <matthias.bgg@gmail.com>,
	"linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>,
	=?utf-8?B?T2xpdmlhIFdlbiAo5rip5YCp6IuTKQ==?= <Olivia.Wen@mediatek.com>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH 1/1] soc: mediatek: mtk-cmdq: Fold the PA low half in
 write_pa helpers
Thread-Topic: [PATCH 1/1] soc: mediatek: mtk-cmdq: Fold the PA low half in
 write_pa helpers
Thread-Index: AQHdgYa1FVPWBvJCUEG786td1TqLp7dJJGwAgABgw4CAAFhYgA==
Date: Wed, 2 Dec 2026 15:17:51 +0000
Message-ID: <d0bb962dcc99df9b86700d63d3ca00119ca2fa71.camel@mediatek.com>
References: <20261201112523.643035-1-jason-jh.lin@mediatek.com>
	 <CAC=S1njmYg27DqJ3VkhSHUN8gGG+jz0USqqYLfM=X=JKTw0dGA@mail.gmail.com>
	 <92ae5a199f83ff73115dca3f21739248f06a21c1.camel@mediatek.com>
In-Reply-To: <92ae5a199f83ff73115dca3f21739248f06a21c1.camel@mediatek.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-traffictypediagnostic: SETPR03MB10564:EE_|OSNPR03MB9797:EE_
x-ms-publictraffictype: Email
client-request-id: 0d64e27f-46b6-4bee-b015-82cc51a31a01
request-id: fd3794f7-7a6f-4ce4-c9f2-08df50876e5b
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|376014|7416014|56012099006|261021121427099003|261102123227099003|261021123027099003|261026140227099003|261022105027099003|261026121527099003|261028144727099003|10067099003|261009223027099003|18002099003|22082099003|5023799004|11063799006|4143699003;
x-microsoft-antispam-message-info: pblbTkJAUDvivy1sDn33lBD8xYzKa+IH4FOztn5MIHrjnLSXGQ6jK1rDlgw0Rhrj9l5YBoW/lPksQ9YVUR+4F3BxcyyzARz7c4rxnjzEdrM1GQ7GgKjQKHonrEcA1lsh1g1mSXR288eaiYi8OyfjGUB1Zd7g+Fp1dPEylu3hcJ10QOfGh4G6eBzKviR8xzxzE1Zk2LVATOH909EeQ+IVRCC8z3lNDNzdunJvem2Qgw1gfSmM545mLCqI3uXaPFYonR4obP3FadyfwDC+oUYDVIqvrulp4x2npj3kSSa/V2trS7r9+nnsf48GGOrBRA0FEFh+nVcUwXJAVYiDZQ/MXGt7dRsCJzhPuRhdoDPRNFvMelmBo5q/xy41/vSo3YNOeAqmRrNERsVEXl1yVz2hp1qxQHCm5ClYq2DRxF2F9MqRQe+j83E7+OILIxDrfeadkgHSwl8qsCfSiqEq0PtXXkLwgIJQLf19AkeXpy40zYL0hymzYfac+JdWlJ5HI+fhmzH0TDTbcfLMmXUAmNxO0SzZSFSoxAOiVJN9S9p38jlFWSJyWGmBA851tsWTETcsywEKnNMbIeazBCBQWkOy3bCFI2CTHmZezwev4Fb0Z43wKN1O5ZRf9oxuy/QFML2N
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(56012099006)(261021121427099003)(261102123227099003)(261021123027099003)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(10067099003)(261009223027099003)(18002099003)(22082099003)(5023799004)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Y0JaWEo1V1lIWHIzNXBpTTVzZ3d1RlNCUUl4YVJzOGNRRkpGa2p6blE4SzhV?=
 =?utf-8?B?WVZxbmpkQS9jVFRvSUsxdGJ3dmpOWTBtRW5ZRVpVcG94OUZyUzdwQUpYRzk4?=
 =?utf-8?B?ZUN6amZuV0xFTElQVy9RWHhKRXRWTXY5UEFkc01hZUFzZXRmN1htWTNnNUxW?=
 =?utf-8?B?Mm8zV25kV1EzeFNYWDA5aGIxeDVwTWFvTW5NZW1Ka0hVVHVtVG5CRkRMd2ZE?=
 =?utf-8?B?RHZSbnZ3UUp5c2piZWRnNUNoUmJrcStWdGFUQjhQY1RQcGlWaWZEQkdoY3Fk?=
 =?utf-8?B?aVBzejBFMGt3Q1FSSGtOWXFJNlV2bEhBRVRrNVRYUkxtdWdZWlJXeFlhamhq?=
 =?utf-8?B?aEgwUFpBbXJZUkNtL1hIajVpN28vTGJMSG1qWFVDdEpWRHdXUlRwU3daYWx2?=
 =?utf-8?B?eGFTdlZTTEs4NGVPQUJWcFNyNGtvaGh4NGp4dUFiMUFmZ3pEQUlPZnJaa2JJ?=
 =?utf-8?B?akxwMkVGV2R1QXY5T0xTMVVEaG14UWFoZFdLS0J0UHJrYkszT0o4MkYzcWF4?=
 =?utf-8?B?a2lOc2VkblNxcHVtNUVicUpYaHhsekNsUnUxNGU2eUJUcVJGVksyTDBvdjRX?=
 =?utf-8?B?RmtUb2MwdTZNNEsySXV2cUkyQjMzeHYyaFBuYUpnZExSdithYWNkU1ZtMStv?=
 =?utf-8?B?ODFFT0VwZ1dvNFgzZUM5UVBaRlJBZ0orTjg1dGVwZDluRDZsV3F5dWJ6bGd2?=
 =?utf-8?B?eXAwYmFSY081Tit2a2wzNHVtUW9neDZCQVpGYUU5ejJjZXBkMDJMT1B0dHV4?=
 =?utf-8?B?bVIwQVZqVklBQ0VYeHV3ZU5KMjJ2a3dxVTd0a2lyaThJZFpad2lMNm95d1U5?=
 =?utf-8?B?ckRCNlU5bUdXdGlTSTRFRUVRYjJtL3ZGYTlrNUIwUVJzR24xODNLbFdYWlBG?=
 =?utf-8?B?N3QwNXJ3a0RUU1ZXOEVXcUl4V1lFY1M1R1JjdktWN2QxKzlpU1ErbmpqTVJn?=
 =?utf-8?B?TWdkaDAwbnZMbEU4cHN0NHg2bDJLeEpqbEVWanFSbW5NMjF3cElxTHErT2VJ?=
 =?utf-8?B?cnJyNVROM3E0NXpKSFlJUGo2RHZGNktTUFBBaVRHTS9MeWtFam13ZU5RaEhE?=
 =?utf-8?B?V2JpQ0EvV3FFNUJNcVRyLzZ0cGJpNDh1WkI3VnFRdWdMNWpManJ5bG40T0Fi?=
 =?utf-8?B?dFBlSzZaWXhFQ3hwajNGQUp1Y1NRM3JwTytUSmFMemNRZGtmRTRHU2g5S20w?=
 =?utf-8?B?L2l0SlFsdnNqcFZOUGY2VFB6QitTcWRoRlhpQTJjNFh1cFlFcHRlSmY1eWZQ?=
 =?utf-8?B?L1I2UGlkRUhDNjBZVGdMZFFsS1E3QWxYYlAzREpZaHpmbjJnZjdDcjV1NmI1?=
 =?utf-8?B?em5GdkRoeG9UUVc3WjRtWXJhNkpaSnJrM3JXNDAxTWpXM1pXTHJFYVhrZzNu?=
 =?utf-8?B?NDhLRk54SmEwSFdQazIrU3Y0MDhUN01VdWIwc1NBb04zamNpaXpDMlkxOEtZ?=
 =?utf-8?B?bnFoOWxEMWlEdGdSZjF0ZGIwUkIwNURJQ01uZHllREVoZ2d2QVdlU2hiZ1Zs?=
 =?utf-8?B?VmxweFowYllDY2hheHFvMG9uMUhlVi9LNkU4ZkZOdGFGdmxqMUFLRVNmZnBs?=
 =?utf-8?B?UDEwbkxDS3dzbFJJVldQeVhRdzBMVWR2Wm56RE10RnhsQjVWTnBDQWxaZVFC?=
 =?utf-8?B?NE5Sc1QzcXdLUHlIK2FqN2s3YkRCZGkxcVRCRURHTlNKQWtwakxkWnVNbDI0?=
 =?utf-8?B?MmI2aUpFWWhkVTUvYXBETDlWT2h2am4wUmROTDRqZTUyM25tOThOdWxZZFVN?=
 =?utf-8?B?dUtFRmcxT1NOQW82aFpIaVBUbHcwTEpJY1ByenFYN0NxYy9XSGQ5OFdIbHl6?=
 =?utf-8?B?eUx6T2NzM2NDTHQ4dmFMcWF2VHRlbHA3VVo4b1hRc0Y2aTM5bmNzQ0dnNnVy?=
 =?utf-8?B?QVV0YTZxSkxTb05XK2lMZTBycC8rTGtTRHQrSkxtYUQxZngza0EycFVoVnpo?=
 =?utf-8?B?dlFodGtRRlY0b1l6ZTYrVUlabXpxZmtjVEFXM1NQaUlJRDZzNXRHNysrQ1Vu?=
 =?utf-8?B?NzNaYllKbXhONkZHU3pEeng0WTZSSkEyc1RaU2JsT1VlbmJFa2NiRzYycXhI?=
 =?utf-8?B?amtoVFZVakhTNkgwd1haQTAwbzNEckc0eFlpYVI1cTloNkQzWmRodkI0d2RD?=
 =?utf-8?B?SkFVQmg2M0U1dVo3SHp6dHVIMENjYlpOdXVuMkwyT0RmSHFGclVVcFZOTGVj?=
 =?utf-8?B?am45S0VWMTQxbmhOVDRKcUZRcnRRMEsvV1lsaW1yVXNxalByT0lFUlBRTkpx?=
 =?utf-8?B?M2NOMkZXeCtVMldNelk4UlRKTzJDUlRwQVdiQm4yY2d6cmRpMm1YRUdScFpm?=
 =?utf-8?B?dmlEYjRrRnJ2SE8vbjdoeUNDZEhCVzg1Mm9XZmNSWmt0MVRMWWRFTncrWDVQ?=
 =?utf-8?Q?NzzHwu73tGeiqJPc=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <1DFDDCCC328A764E8E4B91DE8782B5B1@apcprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: iRKWB/oNDmQUzIEtcPYHzqGzZd1eJ50w9Ylp8JtWNOO2gjI0nAVVmAfYu6DjnDkE/84UjpOY57uXshwMML2UWBbdPhmvkHOrYE8GlMkQvKrXlgLJm0GryUeNQEcaFxuwMuhAUR/b7gQRWGh9oPs+13Fu5sq/XyxWq8RUIyTLpnOq+ATFxuxCRa4A8t4UIyVCA1hh0eiyyFk/9+VBsrTKlZKg64+0e6vZX+ahrMitQc0l73ld+LO+jpqOzezBv0tyrPVtR9iPypFhJbeQmw9DZoNrWVt2hWFPQ5eMYNTxpfhzUB0lsy+ctExXlT9xG10Jlrd1N4SM3QY/X6EZJCK1Yw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SETPR03MB10564.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fd3794f7-7a6f-4ce4-c9f2-08df50876e5b
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 15:17:51.1800
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: vPO0HHb632ZGCBOK4v5areopdyFjhZdkWGPGUUNZhaWbc23KrijjKxdV+apyJEjlsbpsiZCIjr+ktln+IXrI9E7cptbeiVRDE4TE7xQm6HU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSNPR03MB9797
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_071802_367659_B014A922 
X-CRM114-Status: GOOD (  30.70  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCAyMDI2LTEyLTAyIGF0IDE4OjAxICswODAwLCBKYXNvbi1KSC5MaW4gd3JvdGU6DQo+
IE9uIFdlZCwgMjAyNi0xMi0wMiBhdCAxMjoxNSArMDgwMCwgRmVpIFNoYW8gd3JvdGU6DQo+ID4g
T24gVHVlLCBEZWMgMSwgMjAyNiBhdCA3OjI14oCvUE0gSmFzb24tSkggTGluDQo+ID4gPGphc29u
LWpoLmxpbkBtZWRpYXRlay5jb20+IHdyb3RlOg0KPiA+ID4gDQo+ID4gPiBGcm9tOiBKYXNvbi1q
aCBMaW4gPGphc29uLWpoLmxpbkBtZWRpYXRlay5jb20+DQo+ID4gPiANCj4gPiA+IGNtZHFfcGt0
X3dyaXRlX3BhKCkgYW5kIGNtZHFfcGt0X3dyaXRlX21hc2tfcGEoKSBidWlsZCB0aGUNCj4gPiA+
IFdSSVRFX1MNCj4gPiA+IHRhcmdldCBhZGRyZXNzIGFzIFNQUiA8PCAxNiB8IChhcmcgJiB+QklU
KDEpKSwgYnV0IG9ubHkgbG9hZCB0aGUNCj4gPiA+IFNQUg0KPiA+ID4gd2l0aCBDTURRX0FERFJf
SElHSChwYV9iYXNlKSBhbmQgcGFzcyBvbmx5IHRoZSByZWdpc3RlciBvZmZzZXQgYXMNCj4gPiA+
IHRoZQ0KPiA+ID4gV1JJVEVfUyBhcmd1bWVudC4gV2hlbiBwYV9iYXNlIGlzIG5vdCA2NEsgYWxp
Z25lZCwgaXRzIGxvdyAxNg0KPiA+ID4gYml0cw0KPiA+ID4gYXJlDQo+ID4gPiBsb3N0IGFuZCB0
aGUgd3JpdGUgbGFuZHMgYXQgKHBhX2Jhc2UgJiB+MHhmZmZmKSArIG9mZnNldCwgd2hpbGUNCj4g
PiA+IHRoZQ0KPiA+ID4gcGFja2V0IHN0aWxsIHJ1bnMgdG8gRU9DIHdpdGhvdXQgZXJyb3IuDQo+
ID4gPiANCj4gPiA+IEZvbGQgcGFfYmFzZSArIG9mZnNldCBpbnRvIGJvdGggaGFsdmVzLCBzbyB0
aGUgU1BSIGdldHMNCj4gPiA+IENNRFFfQUREUl9ISUdIKHBhX2Jhc2UgKyBvZmZzZXQpIGFuZCB0
aGUgV1JJVEVfUyBhcmd1bWVudCBnZXRzDQo+ID4gPiBDTURRX0FERFJfTE9XKHBhX2Jhc2UgKyBv
ZmZzZXQpLg0KPiA+ID4gDQo+ID4gPiBGaXhlczogNDBkYzViYmFkNjNiICgic29jOiBtZWRpYXRl
azogbXRrLWNtZHE6IEV4dGVuZA0KPiA+ID4gY21kcV9wa3Rfd3JpdGUgQVBJIGZvciBTb0NzIHdp
dGhvdXQgc3Vic3lzIElEIikNCj4gPiA+IENjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnDQo+ID4g
PiBTaWduZWQtb2ZmLWJ5OiBKYXNvbi1qaCBMaW4gPGphc29uLWpoLmxpbkBtZWRpYXRlay5jb20+
DQo+ID4gPiAtLS0NCj4gPiA+IMKgZHJpdmVycy9zb2MvbWVkaWF0ZWsvbXRrLWNtZHEtaGVscGVy
LmMgfCA5ICsrKysrLS0tLQ0KPiA+ID4gwqAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCsp
LCA0IGRlbGV0aW9ucygtKQ0KPiA+IA0KPiA+IFJldmlld2VkLWJ5OiBGZWkgU2hhbyA8ZnNoYW9A
Y2hyb21pdW0ub3JnPg0KPiANCj4gSGkgRmVpLCBSb21hbiwNCj4gDQo+IFRoYW5rIHlvdSBmb3Ig
dGhlIHJldmlld3MuDQo+IA0KPiBIb3dldmVyLCBJIGZvdW5kIHRoYXQgY2FsbGVycyBhbHJlYWR5
IGRvIHRoZSBzYW1lIHRoaW5nIG9uIHRoZWlyDQo+IHNpZGUuDQo+IA0KPiBNRFAzOg0KPiBodHRw
czovL2dpdC5rZXJuZWwub3JnL3B1Yi9zY20vbGludXgva2VybmVsL2dpdC90b3J2YWxkcy9saW51
eC5naXQvY29tbWl0P2lkPTMwNzY3MzQxMDc3NGQ1NzA4MjMyZDA1YTk3N2YwNDdjMDNlMmE0YmIN
Cj4gDQo+IFNPQzoNCj4gaHR0cHM6Ly9naXQua2VybmVsLm9yZy9wdWIvc2NtL2xpbnV4L2tlcm5l
bC9naXQvdG9ydmFsZHMvbGludXguZ2l0L2NvbW1pdD9pZD0wMDQzNjFmMDE2MjVmZGE5ZjZkNDAw
OWQwZGM1YTU5ZTMyYjdiZTdkDQo+IA0KPiBERFAobm90IGFwcGxpZWQpOg0KPiBodHRwczovL3Bh
dGNod29yay5rZXJuZWwub3JnL3Byb2plY3QvbGludXgtbWVkaWF0ZWsvcGF0Y2gvMjAyNjAzMjUw
MzU4MzYuMjExMDc1Ny00LWphc29uLWpoLmxpbkBtZWRpYXRlay5jb20vDQo+IA0KPiANCj4gQmFz
ZSBvbiB0aGUgZGVmaW5pdGlvbiB0byB0aGlzIEFQSSwgcGFfYmFzZSBtZWFucyB0aGUgcHVyZSBi
YXNlDQo+IGFkZHJlc3MNCj4gb2YgaGFyZHdhcmUgTU1JTy4NCj4gDQo+IEkgdGhpbmsgdGhlIGNv
bmNlcHQgb2YgdGhpcyBwYXRjaCBpcyBjb3JyZWN0LCBidXQgSSBuZWVkIHRvIG1vZGlmeQ0KPiB0
aGUNCj4gdXNhZ2UgZm9yIGFsbCBjYWxsZXJzLg0KPiBJJ2xsIHNlbmQgdjIgaW5jbHVkaW5nIHRo
ZSBjYWxsZXJzIHBhcnRzLg0KPiANCj4gSWYgeW91IGhhdmUgYW55IHN1Z2dlc3Rpb25zLiBQbGVh
c2UgbGV0IG1lIGtub3cuIFRoYW5rcyENCj4gDQo+IFJlZ2FyZHMsDQo+IEphc29uLUpIIExpbg0K
DQoNCkhpIGFsbCwNCg0KUGxlYXNlIGlnbm9yZSB0aGlzIHYxLiBBcyBwb2ludGVkIG91dCBlYXJs
aWVyLCBjYWxsZXJzIGFscmVhZHkgcGFzcw0KdGhlIGxvdyAxNiBiaXRzIG9mIHRoZSBhZGRyZXNz
IGluIG9mZnNldCwgd2hpY2ggdGhlIGZvbGQgd291bGQgYnJlYWsuDQpJIHNlbnQgYSBkaWZmZXJl
bnQgZml4IGluIHYyIHRoYXQgY29ycmVjdHMgY2xpZW50X3JlZy0+b2Zmc2V0IGluDQpjbWRxX2Rl
dl9nZXRfY2xpZW50X3JlZygpIGluc3RlYWQ6DQoNCmh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2Fs
bC8yMDI2MTIwMjE1MTM1Mi4xNTQxOTY0LTEtamFzb24tamgubGluQG1lZGlhdGVrLmNvbS8NCg0K
Um9tYW4sIEZlaSwgc2luY2UgdGhlIHBhdGNoIGlzIG5vdyBkaWZmZXJlbnQsIEkgZGlkIG5vdCBj
YXJyeSB5b3VyDQpSZXZpZXdlZC1ieSB0YWdzLiBJdCB3b3VsZCBiZSBncmVhdCBpZiB5b3UgY291
bGQgdGFrZSBhbm90aGVyIGxvb2suDQoNClRoYW5rcywNCkphc29uLUpIIExpbg0K

