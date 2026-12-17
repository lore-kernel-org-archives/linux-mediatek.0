Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A89606A681
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 08:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v+hG6JZr;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=enhxiJLI;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=GBz2OfFJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vbZi7tNuj8C1koqE1dURQOLm2jgpzPquNoAc3tYOEIw=; b=v+hG6JZrb8+olDTxsAtB+GrgM5
	UOCeT5fi3krLDFkEeZdlob/btDt0MqktCgmkN00aAIU5afDdGwaM2XiHyHMi2vFvx6x9Qe46IPjx/
	hFNs+b+CMzxZDAvl+0ZyE7fVnEBGBibjO4HNG3QdRZUzor3ktwxaalnVWTbgACXTZbxwfmxx10puW
	Rh95QyGmudSESGqqMxjRGpFxaHoJuUlH5EaJL3yICnFTYi2IC+K5C7j4DDy77B4G6sKDc4ZWea0HD
	l9QnUNeWbIzZasgmePYt0oJt6EjCmDJhKQNsiMHFhkgaQI/3aNATqhvmeJ3xTsdSJWx/oThsOXKwF
	bQF9a6CQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6U4-0000000G1S1-3RGA;
	Thu, 17 Dec 2026 08:05:04 +0000
Received: from mailgw01.mediatek.com ([216.200.240.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6U2-0000000G1Qs-1GpN;
	Thu, 17 Dec 2026 08:05:03 +0000
X-UUID: 8ba6fe64f9f011f1a36277631523a8d6-20261217
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=vbZi7tNuj8C1koqE1dURQOLm2jgpzPquNoAc3tYOEIw=;
	b=enhxiJLI53ngceJEMMg3aFQrg7ig6wWKPoDwNKtJHVvlUJkMFcz+YbkxuwirAfOIX3CLL6IgGYI2EsQzLPSSke16+18FCpoDhT/5s8gwZVx9KV8643Mhe6MG2NJCddUnrGyMmNGQzxp0yGjxzk1IS77z0T88mmyHN1+2tjXRwfo=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:d8d3ba0d-111b-479f-9ef4-3735a2f2ddd4,IP:0,U
	RL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-5
X-CID-META: VersionHash:d36851b,CLOUDID:8bdf6fd4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|160|836|865|888|898,TC
	:-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,
	QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0
	,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 8ba6fe64f9f011f1a36277631523a8d6-20261217
Received: from mtkmbs13n1.mediatek.inc [(172.21.101.193)] by mailgw01.mediatek.com
	(envelope-from <wen-zhi.huang@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1946272024; Thu, 17 Dec 2026 01:04:55 -0700
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 17 Dec 2026 16:04:52 +0800
Received: from SI4PR04CU002.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Thu, 17 Dec 2026 16:04:52 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Pn78Px3Gitce797AizB8QvXYp1Yo2zVAaaAYn4fTVD9GQd9hqPH0juzOo7+AquFjGw8Iyx2mMkPhwc78JtrxW52l19GiHQGEj4FMUHEsElc6drPi32qpWFAhe6JWwhWF2vEi92LoxgZJBpZQLHlLk0h/qdNaWvNQZ4XV6fJTEyobHPMgWQTEXrpZq5XdsPd+PlLZ+G7NbkuQHKx/SuT2/eTI+FSxzyT0vW8P5TO5yFY0VpP6K78mHV303+W2pO8twT81ZzC0u67kxB8jmSaNmC2D1qyiLnLbBICd27tKkQMXjBpSjte0yWvLKR1LHE/zl8tuQa2CTSv3Db9E7NHLSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vbZi7tNuj8C1koqE1dURQOLm2jgpzPquNoAc3tYOEIw=;
 b=xd1Mpw/2yXRhVHzmQJMGUJ5jw+q9snhNeDV/HUXYS6BS+bmWyaDvHSWFS1x9XFUJA6/CiajfC4Aynms393lVKF1fsTGIytoqBPBdUSH32BMqoe1VcsZDINAKmJiks09Q0V2fIGBkINWP792fMurG62FlTjmMLo6cnp5ZxTDQVsz4TFQNU8Vu8WNgRgehKdyVtkTUReOJlOYIpnG4+kHbSaK06nZ3xcptQaGbPg31MvcBHc8/2515NX0BfW0OopEhSQ87j39f5emJEG33YWAyg1RP8P/GzTsIEUkKtora5lCezw16pMN5eDya0ggt17BmuABesjpzGx/edxzh5nPJBw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vbZi7tNuj8C1koqE1dURQOLm2jgpzPquNoAc3tYOEIw=;
 b=GBz2OfFJXGIgdi/8LL2Bum/1nTBn645YSvaiGQpdqpfISPYwYW0ViMQpm12Y2wvO3JLbx57Nuy+ofhok60CKgPZ3SzkK0+TypOsi2XcAJ8yK8pSTpHwuApIW9KgQRR7g7xXG2iOgIWMcKsL46rqjaPyYBpWFypkOEX5ijvQg9A8=
Received: from JH0PR03MB7807.apcprd03.prod.outlook.com (2603:1096:990:3b::5)
 by TYNPR03MB10227.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 08:04:48 +0000
Received: from JH0PR03MB7807.apcprd03.prod.outlook.com
 ([fe80::6a18:f36d:b1d2:7ea7]) by JH0PR03MB7807.apcprd03.prod.outlook.com
 ([fe80::6a18:f36d:b1d2:7ea7%6]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 08:04:48 +0000
From: =?utf-8?B?V2VuLVpoaSBIdWFuZyAo6buD5paH5b+XKQ==?=
	<Wen-Zhi.Huang@mediatek.com>
To: "jackbb_wu@compal.com" <jackbb_wu@compal.com>, Loic Poulain
	<loic.poulain@oss.qualcomm.com>, Sergey Ryazanov <ryazanov.s.a@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	=?utf-8?B?U2hpLXdlaSBZZWggKOiRieWjq+e3ryk=?= <Shi-wei.Yeh@mediatek.com>,
	=?utf-8?B?TWluYW5vIFRzZW5nICjmm77lmInptLsp?= <Minano.Tseng@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
	Robert Yu <robert_yu@compal.com>, Jeff Chang <Jeff_Chang@compal.com>, "Eric
 Dumazet" <edumazet@kernel.org>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>
Subject: RE: [PATCH net-next v15 1/6] net: wwan: t9xx: Add PCIe core
Thread-Topic: [PATCH net-next v15 1/6] net: wwan: t9xx: Add PCIe core
Thread-Index: AQHdjf1Ia1BZ4fRWiUC01/8LvH3MxA==
Date: Thu, 17 Dec 2026 08:04:48 +0000
Message-ID: <JH0PR03MB780710484EDC7FF2C7DDFB59DA5D2@JH0PR03MB7807.apcprd03.prod.outlook.com>
References: <20261209-t9xx_driver_v1-v15-0-14d1ca382e75@compal.com>
 <20261209-t9xx_driver_v1-v15-1-14d1ca382e75@compal.com>
In-Reply-To: <20261209-t9xx_driver_v1-v15-1-14d1ca382e75@compal.com>
Accept-Language: en-US
Content-Language: zh-TW
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-dg-rorf: true
x-ms-traffictypediagnostic: JH0PR03MB7807:EE_|TYNPR03MB10227:EE_
x-ms-publictraffictype: Email
client-request-id: 5f52fa89-2917-4a69-b447-cdef52a0dd0b
request-id: 287e3765-b469-473b-b02c-08df5c146b81
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|7416014|376014|4143699003|11063799006|6133799003|261021121427099003|921020|18002099003|22082099003|56012099006|261102123227099003|10067099003;
x-microsoft-antispam-message-info: eQ+HHH0XyCANM55Lr3hwBTh7GBkQtX02TSe1LRBPQ/NcK6gsx7GJxFT5pGWBNLNtB0UHCpwxBTw6DO6zbzkvhvqyWmiMnl6GhFb1aAC/3l8XGEBib8Q5qisP4aVFX09iCCuIkzIp+5skox1ebHY9/WmDdRHq4vy0OLuxZdVPR9jawB6mTbXa3gDxaxIOSIS8MQBRcE5L2SIQL9Wc74BuI4Sdm/9dbi31smKBOigGWpIQBFoCVu1VpGJkExwH1Hu/v4b07+thK5+vptF74heyglD5qB37KS1M/O60//mYsuQI/5wTmowdRg4w4x8Q7YVWh8FQFbVYH/1bc9Z3HhysspTjy5uJGmJBfrSrTFyDKXwg4qg10BQplV2iqftLpvyeeQ6kKSIKiitVh7DfeemOLy6dr7Q0sytTAADipSqm0Tu66wl2VADNdsTKEApte7aCGJuqqLnglkzJQVv/Vyy414pIp8Gj1Wa2abQId3LRoICDL5McTh5k47mRWFYhd9dampJvncgcdC2LYJO/vaQT0ogs6H/CdKp0GQU8hPeT1b8uKWCTSFkJ0/sE0/Ysph1xjq4dkzfKKMIf7/ymjpbFJhbu4ix7uofk9lccppTBjg2osWem1aU9jFZFsrlfHRmQZ+NQf9o/hWjD/lcBCXwjQnQUNYsi/JCW6GMuwxkUWPnFe+BPLZt741CRVK19S+U+ZaWrxJbHRmoRjZy73VNWgw==
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:zh-tw;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(376014)(4143699003)(11063799006)(6133799003)(261021121427099003)(921020)(18002099003)(22082099003)(56012099006)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?UlpUNXVXODEzVnk1bGx1ZnlMaVpkek1pOW9NK0ZsRzhDYTB5d3FKeDVtS1g5?=
 =?utf-8?B?ZHRmS0I5cTcrTkNVV2FUbnN1OFNqaWwrQnZOSkdZdTZ5eDRjVWRsZ0E0cUI5?=
 =?utf-8?B?TCs1ejRtVVVEeVZBVEpJQldIWmlPUWM4V25uK0pIYk05QlcxVlhlV040UFhj?=
 =?utf-8?B?TDNuWVprWGlvOCtub2hYdlh5NzlQamZ5WnY3MVRWZXdqbkE4OVpEWERqMjNO?=
 =?utf-8?B?YWY0MlVmVENiYU9lZkVBTTdGU0tIZERFU3BYN1VIVHp3V09oTThQYkhJQmFB?=
 =?utf-8?B?ZWxjSHJSbTFJbnJPUlJidGJnSC9nRFFseitlWWdYV0NnOFhHSGFueWNpU0Q4?=
 =?utf-8?B?cGdJWHRQNEd0RUtFRnZqNEV3RDJqTnZQQ1dUa3pXNUxJTTZiWTR6QXJuN0NZ?=
 =?utf-8?B?OVR4Yjhub0JCeGRCV2poRXdLZG5PV3lLempVaS9aYkNHNGY3Nm1jaGJEMXZm?=
 =?utf-8?B?NmRaelpvc2lEVHZUZGU0NTdpdVF4U0taTHMvR0QvMXRySTBFOXd1ZlZ6UmVM?=
 =?utf-8?B?cEJDenVWRG9IbXpUZjI4V2lzTzZrUUxMYmRITnRFdFZjOTJHYUtDMkRjakFO?=
 =?utf-8?B?YVFhWEpqTXJZcFJRRHBuM0JiZjZ3ZW9YN1o3RGZ1WklQd1lUaFFYYkh4ZFJ2?=
 =?utf-8?B?TUp3Z0dpeHVuRDVQQVZtajRraHBib0tkZE1jdTBxTldpZVk4eXU4b3pWa3NC?=
 =?utf-8?B?OWg4eUtXVnVBaEpoMTJqY00zZTFPaTdGb3pscG5ibUh4cURKWFQyb2k0bDlC?=
 =?utf-8?B?aG91QnVONmJ5YUN0RmhZMHJBdXcrMVJYS2hoKzVzRTJyY1BPV3o5bHowZGl2?=
 =?utf-8?B?Z1ZucVNKTXdKZDlYOW02UXhnTGpoZ0VWbEZyZ0dBb0MwcHNYcjVaQTB5dTEy?=
 =?utf-8?B?dnJZVnh6Ujl2RXltMWRmWGFUNktTdFBjYnhYNkxuczlFcTRDd1JGSHlLeFhF?=
 =?utf-8?B?ZmpCeGJJenc3QWo1eWlRT2VsUzVHemRsbGx1UmpEVHFQY1QzaFh1dkRMTUFN?=
 =?utf-8?B?czNObFF3YWVEclI0T3FZV2ZMRUZUTWNMTUxnbWlnQ092Y0U1dEFkWW1oZlMx?=
 =?utf-8?B?YWhHVUNUaHJPSmNpOHlCVmdybXRYTTJzMVJTS3FSNXhWK3FRenFENHJtTDEr?=
 =?utf-8?B?RUZWK0VMYnZURDlrUE9RR3ZrUmRKdWg3a00xb0x4QUxFV2R1cjViN01QZGtq?=
 =?utf-8?B?eG5ZbjIxNFRrb0t1NnpvQmNDQU5jRVdWV0NBejdjTFFLVzBnVVBYOW96RUpm?=
 =?utf-8?B?TmdQN1IxMVE0eGs0ZnBuZkFaVjgxbUlQS2M4a2J2cVYwbUFJVlFIMlg2OUZT?=
 =?utf-8?B?T0YwSXhxU3MzdjRYOElnUWpOSVdqRnowMEJZdUpRMWplR2RZL241STRzd0tH?=
 =?utf-8?B?Y01aMDdyQkNjbnpTUUZ1OGVseDFuYzJ2cG9XRGtNL0t3RXdwZkpLU0pjNDV5?=
 =?utf-8?B?TUpHQjVkaVpNYzZWbDJIeDVEalJCSW9aRmZYQUcxSm5KZzdJSUVwd3lhS1g3?=
 =?utf-8?B?S3hDaTg1QzJMb3NZRFpDUk1sWnNYMjVBZUZTcHRhNEE3MVZWcy8zb0UzSVpZ?=
 =?utf-8?B?U0pFT1ZXR0dienNYWWpmSXpVYTVCVVVOTWZyT3RKS2ZYdUlZbWVDVDhaOHlR?=
 =?utf-8?B?R3hYRURIWEpiRHErOWNBYzEzT0tqZFVCYWRPYklXUi9HWDBQRnByY0dNMWox?=
 =?utf-8?B?WkphKzg0aGhpSVIxVlkwc2ljNSs1TVowd1ZPV0dXVE44UkFMKzN0K3Y5dXg0?=
 =?utf-8?B?TUdVbFhsQmtidzFpSUZ2VUlITnl1ZUFjZHkrUWtEeFE0R29rbGFEQmFqallO?=
 =?utf-8?B?ZkYxczRxZkF4cUc1MWhldUNCUkdpV3UzeGU4ZGs4Y2FQTG9PSUxMQVdqZ2pt?=
 =?utf-8?B?bTIwM3hVNmkrSjRZaTFsb3JmWHdlcDlVa0s3bXJDVWxndEVGL3pLK1cwUUM5?=
 =?utf-8?B?RGZackljZXdlOU5JRmdzYzVOMWJOc1U0bGJ3bDljM2pEOWlqQ3l4ckI1N1Bs?=
 =?utf-8?B?V3A4RlNkYjZqUVRjZ1N3STdGWEFxSG1UWWJkTHowT1prNk8yaTZqaVJFUmlJ?=
 =?utf-8?B?cmlxM2k4ajJaSVdqOVZ0SHpyM3hQb1FZWGJkcXZZMlNMa0RqSDBRMU0vVXlv?=
 =?utf-8?B?bDBSRXA2cUJsSUN4TVc1UG80OEYwd3Y4ZFArcFVldDBVSHp2QVNxNXNVV3d0?=
 =?utf-8?B?WWI3WkI5eG1HdElFMlViU0tjcDJkYVAraDFjcnVpRnJ5M3FiTlZaZk1LWGxj?=
 =?utf-8?B?TUF2V1A1cnVMeGFkUndKSlB5dlNmb0lpK0xBcFVmWUZiNTJ3UnhBem5BSHBZ?=
 =?utf-8?B?OFpzS3BuQStNN21DVWhiaVBmeWdUR3VVQXdTMGgveDJNVkNDT0FjUT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: fWhYpRCl255p1l/YQSXdRTpU4MMMnZcm/GL25bWLNAz144H7UFqa1AgyphCOE8uA2M8fl10ji2xZG/ZpREeSGRwNzNtTxTxt6hq8mx+p6V6m08jRhkDZtiOT5EqUifKOT19wWSd3IiUVaowiM/ckzSIJpPHyOeZJ7ueSah06l6pxU7qRicipAC8b/jb9MK6rk1qQR1uMTYuggNtAQ6+eLuYQrDKiFOkZGVuaZNruDc85dwdhnT8LfPXbykXxsQUGGl2vtJplre8y7ESdWPWLYec+egNi3pwFjfSeNqAu+bFaY6S9q25IuR+4QmmqfrNJQvJimSh5EMU1+0M779s6pA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: JH0PR03MB7807.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 287e3765-b469-473b-b02c-08df5c146b81
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 08:04:48.2181
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: QzWs1cH8bFg0XqegNDxmFf0pPQx8rjlPMBk+Nwk8pMxdU0Sh7xF+7cNQE9TBtIzDsJ4u2jorzu8sRqXqOXkWIdR6MUr5Gf0vmTNDy3ThBVQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYNPR03MB10227
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_000502_370918_0F0E3B65 
X-CRM114-Status: UNSURE (   9.84  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgOSwgMjAyNiBhdCA1OjI1IFBNIEphY2sgV3UgdmlhIEI0IFJlbGF5DQo8ZGV2
bnVsbCtqYWNrYmJfd3UuY29tcGFsLmNvbUBrZXJuZWwub3JnPiB3cm90ZToNCg0KT3ZlcmFsbCB0
aGlzIGxvb2tzIGdvb2QgdG8gbWUuIEp1c3Qgb25lIHF1ZXN0aW9uIGZvciBteSBvd24NCnVuZGVy
c3RhbmRpbmcsIG5vIGNoYW5nZSBuZWVkZWQuDQoNCj4gKwlyZXQgPSBtdGtfcGNpX3JlcXVlc3Rf
aXJxKG1kZXYpOw0KPiArCWlmIChyZXQpDQo+ICsJCWdvdG8gZnJlZV9taGNjaWY7DQo+ICsNCj4g
KwlpZiAoIW10a19wY2lfbGlua19jaGVjayhtZGV2KSkgew0KPiArCQlyZXQgPSAtRU5PTElOSzsN
Cj4gKwkJZ290byBmcmVlX2lycTsNCj4gKwl9DQo+ICsNCj4gKwlwY2lfc2V0X21hc3RlcihwZGV2
KTsNCg0KSSB0YWtlIGl0IHRoZSBsaW5rIGNoZWNrIGlzIHBsYWNlZCBoZXJlLCByYXRoZXIgdGhh
biBiZWZvcmUgdGhlIGZpcnN0DQpNTUlPIGFjY2Vzcywgc28gdGhhdCBpdCBjb25maXJtcyB0aGUg
ZGV2aWNlIHN1cnZpdmVkIHRoZSB3aG9sZSBpbml0DQpzZXF1ZW5jZSAodGhlIHBvc3RlZCBNTUlP
IHdyaXRlcyBhYm92ZSBjYW4ndCByZXBvcnQgYSBsb3N0IGxpbmspIGJlZm9yZQ0KYnVzIG1hc3Rl
cmluZyBhbmQgaW50ZXJydXB0cyBhcmUgZW5hYmxlZC4gTWFrZXMgc2Vuc2UgdG8gbWUuDQoNClJl
dmlld2VkLWJ5OiBXZW56aGkgSHVhbmcgPHdlbi16aGkuaHVhbmdAbWVkaWF0ZWsuY29tPg0K

