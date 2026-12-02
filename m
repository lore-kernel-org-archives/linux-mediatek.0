Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52F3B606A683
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 02:49:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SKVSUDBO;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=po0YDOoE;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=qWTPpjRn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Nyo0kAfDkb4XHGS0cC0M0L4KpS124Oj/2y0slb8d2Jk=; b=SKVSUDBOvmiATicHLSnVf73baa
	eSQB9IBwTNZEKOqaOdFsn/s80A9wTAOR/2x2St6e+4FtI/wIBbp6NEJB+sKV3CQ1cGYdfpXO1Ch+P
	6wSPyGyBEJP6yLB3Fah5otuFH//8uDoSfJcMK+GpNXnZZy1nDCGSXgEOUaKY6i+YHMjCPhuLZ/7rn
	sr7kh1mGIKn+RMnjKBe7Dg5FGZ3dQk4RCU2bp+MFcXUiaOmx2pjVQQBGYOKMVkUnlO4SaN9smLN0u
	WXbiupgugLLIeK9Cu7KfE6hJLeiX4VqS/r3kdS4plAzxE5+3PG3owk1m6Vf55OcHfOwttBdji2g7u
	ATAgTt3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYaPL-0000000A1vI-3Q7y;
	Wed, 02 Dec 2026 02:49:23 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYaPJ-0000000A1uB-1DRF
	for linux-mediatek@lists.infradead.org;
	Wed, 02 Dec 2026 02:49:22 +0000
X-UUID: f5d2124eedfa11f1a170bf5142e12a73-20261201
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=Nyo0kAfDkb4XHGS0cC0M0L4KpS124Oj/2y0slb8d2Jk=;
	b=po0YDOoE2pfFnB1H61/gA+dxLbSWuejK2da+/UyXxF0349S/HxSZLWxhegLdVZjHHMOT68pPfkYTHPlsJC2L57Xzug48r8/jGTCFxXY3/fL40Z+S7yCR9mnCwD1S2DVqtNe+DeOC66YvMkLyY94Ms2fWudc2RMs3DldLiXipHR4=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.21,REQID:3b7d710c-26af-4437-87bc-5d9edb797eca,IP:0,U
	RL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-5
X-CID-META: VersionHash:b0318ac,CLOUDID:f3db1067-4b51-4c95-bb1b-80ac6aad9c96,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|836|865|888|898,TC:-5,
	Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:n
	il,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: f5d2124eedfa11f1a170bf5142e12a73-20261201
Received: from mtkmbs11n1.mediatek.inc [(172.21.101.185)] by mailgw02.mediatek.com
	(envelope-from <michael.shih@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1696445439; Tue, 01 Dec 2026 19:49:14 -0700
Received: from mtkmbs10n1.mediatek.inc (172.21.101.34) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 10:49:12 +0800
Received: from SI4PR04CU002.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Wed, 2 Dec 2026 10:49:12 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WBBlguX3IEis+JEtUmGI8441uC4OSqjVVp6xQVuwEEopRrOR/XuSfU60u1q1MtLxBozi17dGMhkxBFWozbet3ft0pmQmUiDOPQaJ/Av0O6V+Y/Y/0RGKoAPLLU9Pal5yEOpFYYMXoy+sRgrz6FzXTL5M5KkMcrg150cMp+kddh6FreSfZjHemfdXP2cai85pdXT0C2sqqX9jp1GZcaJC+uRvZ1FlXxGnfDN0qDFca9PvqQcWvKbu/BvBnUB+rW2sMZi100nT4Llice83XumQsjEDLSabxTffACfNDaPH4FWJFMTzfRQj4nTtP9GTtzx4sq/MiJiVkGBoyGAk8KVQNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Nyo0kAfDkb4XHGS0cC0M0L4KpS124Oj/2y0slb8d2Jk=;
 b=BIZ6yPsXNtEH+H45mRuU01qmr1pZOfMpfffGFKr0IF431NTbvVF1+9TQmZOGXyg3f5FBtgcfX2b576vdQ6tEKOMhzpHqlUbjwlVtcvV4ptcKG+APdnl0OEx0j3G0HHrl4XrKrCnc0fJLbJ0uNd7FUnataWTSzmJiLUy/ghwFk8tnJeq383Kv8OxFjfHjPsFaF5lCfyjxKWzO33PtrZWNy9moMhiti0/P5s4KPZNmWkLlSwuVieCTdFeaWC6skT682zuS2npI1/r8wgMaeKNDxfl1kgyd3W3HvMzNrqlWerg/ZejZsYxjKx5IAkht7wDgmtpT5spElO/ZchcQLWJZaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Nyo0kAfDkb4XHGS0cC0M0L4KpS124Oj/2y0slb8d2Jk=;
 b=qWTPpjRnKlEPDwE3jtOdh2GmdZsyf9KbAK5WsNFnsqqhIJwwSpDzmH1BTm6Cun0qEJSWNhsc9rR4uk/eAo473RyJbv6YT8nP3gGyDUvlMf8wctGn43wB/IAlQ7Q+PoFKybIgNc7GplJGNO6E4svY375lvxLw+ZM78kyOQAziJH8=
Received: from TYZPR03MB5742.apcprd03.prod.outlook.com (2603:1096:400:8f::9)
 by KUZPR03MB9444.apcprd03.prod.outlook.com with HTTP via P2P; Wed, 2 Dec 2026
 02:49:09 +0000
Received: from TYZPR03MB5742.apcprd03.prod.outlook.com
 ([fe80::ffd:f333:4ece:dfbc]) by TYZPR03MB5742.apcprd03.prod.outlook.com
 ([fe80::ffd:f333:4ece:dfbc%5]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 02:49:09 +0000
From: =?utf-8?B?TWljaGFlbCBTaGloICjlj7LlkJvku7Ip?= <Michael.Shih@mediatek.com>
To: "nbd@nbd.name" <nbd@nbd.name>, "lorenzo@kernel.org" <lorenzo@kernel.org>
CC: =?utf-8?B?RWFzb24gTGFpICjos7TmmJPogZYp?= <Eason.Lai@mediatek.com>,
	=?utf-8?B?S3VuIFd1ICjlkLPorLnoh7Mp?= <kun.wu@mediatek.com>, Ryder Lee
	<Ryder.Lee@mediatek.com>, =?utf-8?B?UXVhbiBaaG91ICjlkajlhagp?=
	<Quan.Zhou@mediatek.com>, =?utf-8?B?RGVyZW4gV3UgKOatpuW+t+S7gSk=?=
	<Deren.Wu@mediatek.com>, =?utf-8?B?TGl0aWVuIENoYW5nICjlvLXnq4vlhbgp?=
	<Litien.Chang@mediatek.com>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>, Sean Wang <Sean.Wang@mediatek.com>,
	=?utf-8?B?TGVvbiBZZW4gKOmhj+iJr+WEkik=?= <Leon.Yen@mediatek.com>,
	"linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>,
	=?utf-8?B?SmFjb2JzIFd1ICjlkLPnj4jmvoIp?= <Jacobs.Wu@mediatek.com>,
	=?utf-8?B?SkIgVHNhaSAo6JSh5b+X5b2sKQ==?= <Jb.Tsai@mediatek.com>
Subject: Re: [PATCH v6 2/2] wifi: mt76: mt7925: support per-channel survey
 dump during scan
Thread-Topic: [PATCH v6 2/2] wifi: mt76: mt7925: support per-channel survey
 dump during scan
Thread-Index: AQHddkNbL6a1le0dXki/MD03jnFH/bc+1DIAgAJFpYCACAkIgA==
Date: Wed, 2 Dec 2026 02:49:08 +0000
Message-ID: <7f65beadb11540b5e3b8dcfff7e0e7ab855f52fa.camel@mediatek.com>
References: <20261112075558.1813785-2-michael.shih@mediatek.com>
	 <20261117032530.470475-1-michael.shih@mediatek.com>
	 <20261117032530.470475-3-michael.shih@mediatek.com>
	 <2ea4dc91-9235-4b54-ad7e-0fcefcb933e5@nbd.name>
	 <a865eaf5c06a8f8953313e62c074d0a2e1cfd621.camel@mediatek.com>
In-Reply-To: <a865eaf5c06a8f8953313e62c074d0a2e1cfd621.camel@mediatek.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-traffictypediagnostic: TYZPR03MB5742:EE_|KUZPR03MB9444:EE_
x-ms-publictraffictype: Email
client-request-id: c064bb4b-466e-4977-8cf0-af72449d0efd
request-id: ac8fcf61-369b-42bb-6500-08df501ed694
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|376014|10067099003|56012099006|261028144727099003|261022105027099003|261026140227099003|261026121527099003|22082099003|18002099003|11063799006|4143699003;
x-microsoft-antispam-message-info: Hr5JEeVIbyLEXMVILAbXT+DdbUMSPNDz2fkT5ViRTO3dkwAruqbDPiIg7b1OcXs1cR//Snx+LNCBA6E1LGPkK/PmOrGVREBsDpwuVR/JOBg9tj82Zlt3bIIgbjwASUZNkI3nq96CzWi3zLC3s688QEn4WAISfOoqZOrkTjqx7ZUWxXBTaE3eu6RsfWuA+F4yhcvLuVazThrMxgDjhf0Yo4Q9HA1NlCuaIJcpiQ5zmIvkEipxHPKQAGhdMO1mCnnu23ns70KubEhbLHYktS+BY13zjyyQo9P00VdlmTkiB/f3AECZyhP5DGHZurIdYwvDF7/2P8UcuuwWnkYGDmYvgz+E3aJnNQKTk1hlhjS76ac7cnkOdlqBT6AdXTRdBcQd/tDuaeGzidK4SEdxtTilz0fu2LXCHL6o/wctEAaZvWkCNRI3ThCqbhRbqS+2zYxOgU3EGzlTvp+vLiaLiwgGvjSTjt3wU4prNBt/UWj2Uhif2lM9hhi5yh1oo4nfn9VmkBn2SJTavFUJw0vXLJHjWer7DnkJF/hvdkeRduqkHkhv1tOb8vsnCRgF7cVEGcJgXgU+uMUHzDXsDr8xtxs9WeaOpVcu2GZ2DbQaHzQOkhVHmdaRc8hLkC2YO27TVHZ9ODm6DhbSeB+SqDYVxTiIHk8JhmPs5iGKlNOHYUMUCbE=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(22082099003)(18002099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?SGMzTWIvMG9Ka0xQT3M1ZEZ3MjA4Y1ZUdkdNaVZhOHRIOHFtTTdxSkdORkJB?=
 =?utf-8?B?dXA1TzdqaWtwYUZxWVErV2NqdzFsaGFjVTV4UktHMDdIcytkZGxKSVdDdk5V?=
 =?utf-8?B?anFUZU4zcVIxZHFFS0IrVG54U1BlcXdxOWZUMHFJSVM3QzZXdmt3cHR2dnY5?=
 =?utf-8?B?WWJqNWJHemVLREZ0K2ZrN1BHcXVDZWw3dktjT0ExTERzODBWR243VE4rWGJi?=
 =?utf-8?B?TU5JTS9GM0V6ZDZ5NElsdTBDOXlCUzdFMkt4NmphVDA0d0ZnZ0toMEo0Vysr?=
 =?utf-8?B?TXBqZEtNVWRIYm9CT2V1aTRleGI1Q3JKem5HVWtMSFFhV1hEQUc1ODhVL25l?=
 =?utf-8?B?UHFwVHRybUltZVNIbXd4UjNIeDd6MzI1dVVIdHZEclJ1Y1BzdmFNUjQ5QXl4?=
 =?utf-8?B?YXh3OHUzd0lQNGtja1E1bDRpYmIrQ0RUQ2JhSFJWb1lyakVyejhNU0I0NU8x?=
 =?utf-8?B?NzJRNDFuYW5LMEl0WjcyU2NaZFpnVCs0MVpJU1F6UFRyRURaZ2NmR1hqQklM?=
 =?utf-8?B?bmFVNlRHZ05ha1ZzQXdEN1plNHlBakdSZFVlTUY5SnRWQ2hqYU9iQ3E2eUZp?=
 =?utf-8?B?NjFOUTVpbm1jVm1jWVlvT3hQV3RtbkEzOEEvNGFsOC9OYmo5dTJxTFhmZTZO?=
 =?utf-8?B?amYxY3FjOGJGY2gvUmdFL2JqMWc4cCsrUEhlZk1jblFmQTZGQTdBTzhGYzNk?=
 =?utf-8?B?R25uQWt6cWQ5M2VQZ3Z4SWljYkVXM2NLdVZDTWJTZng1VHFuZUFVR1ZodVJM?=
 =?utf-8?B?d2xwMFQzaUxLOElOTzdLdDJjRk4xcDZTbmZNZU8wYm1jMmppNjFFVk1ubXNy?=
 =?utf-8?B?WldGMkd6d3pYUjlnSmd6ZVV4YThiT0JqdE9XSWl0MHVPUzJBVm9oRXo0RERU?=
 =?utf-8?B?ZFFsYnplS2RpMzFhc0xOZ05ON0JhcnkxNzFobHRZQm1BRC95VTJPL1BSNE1M?=
 =?utf-8?B?Nm5HbGxjK05LeXkyUG9aWnlKY2V5TnVTMWJRcGpxSmR5UTZWczNyU3UzNFp2?=
 =?utf-8?B?TEJJTWFXTkE0OFBORElYOXVHbHhnUE5jUmZWdjJ5RU9yUkdjSytiRm04YU1n?=
 =?utf-8?B?NnE4VDUwb3dtNlQ0ZENEQlBIVXFjOElWdFZEWjZCTEpoaEV6U0p4M3ByTE1h?=
 =?utf-8?B?Zit3cSszV3FFcEhiL1plNWMrZlc1UkxrMmFMYll4K2RZM1lVbldGdlRPQXk5?=
 =?utf-8?B?SklYaGZiSmMyL0xvTmpJR1RIZCthcFVBblZib2JUei8zaHhsc0ttVlkrRnZ5?=
 =?utf-8?B?UkdVbjBoOEJibHh6M3JvZUJrcmcySXJEQXhzejE0WlJ4SFFTMVVnNWFYNHlM?=
 =?utf-8?B?MUlPSVJXcTQvcFhGQ3V4cWJoWWE5Mk1wd3g0QlFRVmpWd0pmTURxRjBCbzRK?=
 =?utf-8?B?NFo2eXZGdjY5ZVhXOHVRa1orMitMSVI2eVdMT1hhUHFkYW5vcyttNWJBdHlS?=
 =?utf-8?B?MytFQlR6UkR1QzVHNjZVY1hvNElsWDRCdDZwaDBjczl5eklCRlBud0pBL2Jz?=
 =?utf-8?B?MHVjL1FuY1RTd0dPdzF1eDlQL3loZzJHQnhmdkFqVDFEbFBITHlGQ2RtZE4r?=
 =?utf-8?B?VnhoY3BqK2tkbG8xV1d6WitIWFNpQmxLc0NwalZCdHZzVkdFaC9EVW9SWHo1?=
 =?utf-8?B?UXhHU2dJTG4xQjdrcDNxMTR6NDMyY2g1Nnc1TEQ5eEUwcVkrMW9IcGlRbi94?=
 =?utf-8?B?dWN4dm55QVNsbmJ6RmxtaEt3QjZpYzNqT09sWk5QQ3dva21EYjRtaG9IZ1o3?=
 =?utf-8?B?N283SWNBMWpldk9DSEZoN0h5N0JNbjNpbE8vdDhqWkVNbXU1djBsV01CaFhD?=
 =?utf-8?B?bVVDa3hmdEFMOUhFL2paVlE2M2kxN1dmWC8vQkRCZE5XaDFzNENiRE40QldV?=
 =?utf-8?B?V1pONitWRXF4QXRaV3E3THN0bSthUWZwQlhURUdMV0VncEtHaEpRakUxSy90?=
 =?utf-8?B?c0hYTmFlcnkvMzZEQXVsMGVtUVRkdG9EcFBlWElPUEJ2cGZPYmo4NlJ5YmlE?=
 =?utf-8?B?L2NDTWFucUxGRGtuVUR6dDNrQWxxQjNBMGNBM2RTSXFvSzg1Ujc2a0IvMkxE?=
 =?utf-8?B?Y1VvSXZFQ001UENOdTQ1RklhcmUzbjdiRnFBNEtXQmxzSFRBbW9KZVRhbHc4?=
 =?utf-8?B?alJIeDBkcmpHODdUM3ZXMnJrYldaZUJMMWtMU2cxNEtVdFU1Y2ZIKzhndUtJ?=
 =?utf-8?B?MjNuSUVCOWxhY08vNkVFTUV5c0JYMnBQelZlVzExT24yMXkxeFpmN3NPYVpN?=
 =?utf-8?B?RzI0ZEFhVm9Ld0lZeDk2WHJvR0tYRklwbEtlMzg0M0o2Q1FXR0s0b2VxeUNB?=
 =?utf-8?B?ZU9OLzdrb2NTZ3hWMDM2M1Z3QjV5Vzhucm1JY2ttQWJYZUI0S1lXakt5RDIx?=
 =?utf-8?Q?fnq2JMP1M/EiKsyA=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <8C44D7E7C422814A9BA6F81F24619B59@apcprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Jvjp8IrCwDnJ7mPnGuYeyJl6UJGYcxL12DZc19RbnsASZPrgmaDNQE8hpztGeQMFercKr9/798Boig94CkNJvIVtYyugV8417Kj2sOE2jhaEq7Xh3KkT7W1vH0FlMkT9QSjsQx9NtrmlL7rrQq/daCsqfH4Xp/NjYHmmrQwJ6aVWA8WUdtjC2Isw7saPWVS8To9v6kPR2umOSCvr8yiv0W/oLSMjqX4aqTOG5x9gRivoEUxOL2LaDWBWcKXk7pcyY3UNVtEHgj3IotGEFKN38vVk2WQo4+GUr79KRItqp7jDJ1m0qaMCJOOYmILBvCI8yQgDufKZfrj8eGFbA+skyg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYZPR03MB5742.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ac8fcf61-369b-42bb-6500-08df501ed694
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 02:49:08.9144
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Rf9gXRodsbIw+DK7LoHcxDsri+2x//emfVF7QGZ3ipQDt9sAUi2Mn5ad1hBMYyUYEAu6f7w4SBPIWzWE6iq9/VvaN4JlGCt4rRnHMURMfe0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUZPR03MB9444
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_184921_348036_3189B77B 
X-CRM114-Status: GOOD (  19.76  )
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgRmVsaXgsDQoNClNvcnJ5IGZvciBteSBwcmV2aW91cyBmZWVkYmFjayBlcnJvciBmb3IgdGhl
IE1MTyBzY2FuIGNhc2UuDQoNCkFmdGVyIHRyaXBsZSBjaGVja2luZyBvdXIgTVQ3OTI1IEZXIGNv
ZGUgYW5kIGNvbmZpcm1lZCB3aXRoIG91ciBzY2FuDQpmZWF0dXJlJ3MgRFJJLCB0aGUgTUxPIHNj
ZW5hcmlvIGZvciBiYW5kIDEgb2Ygbm90IGhhdmluZyBhbnkgc2Nhbm5lZA0KYWlydGltZSBzdGF0
cyBpcyBleHBlY3RlZC4NCg0KT3VyIE1UNzkyNSBGVyBzdXBwb3J0cyBEQkRDIGZvciBNTE8gY2Fz
ZXMsIGJ1dCBkb2VzIG5vdCBzdXBwb3J0IERCREMNCnNjYW4uIFRoZXJlZm9yZSwgdGhlIHNjYW4g
Zm9yIE1UNzkyNSB3aWxsIGFsd2F5cyBiZSBhdCBiYW5kIDAgYW5kIGJhbmQNCjEgd2lsbCBuZXZl
ciBiZSBzY2FubmVkLg0KDQpGb3Igc3VtbWFyeSwgYm90aCB0aGUgcHJldmlvdXMgY29tbWVudHMg
YXJlIG5vdCBhIHByb2JsZW0uDQoNClRoYW5rcywNCk1pY2hhZWwuDQoNCg0KPiBIaSBGZWxpeCwN
Cj4gDQo+ICgxKSBUaGUgY2hhbm5lbC1pZGxlIGNvdW50ZXIgaW4gRlcgd2FzIGluIHNsb3QgdW5p
dHMgKG9uZSBzbG90ID0gOQ0KPiB1cyksDQo+IGJ1dCB0aGUgZmlybXdhcmUgYWxyZWFkeSBzY2Fs
ZXMgaXQgdG8gbWljcm9zZWNvbmRzIGJlZm9yZSByZXBvcnRpbmcNCj4gdG8NCj4gRHJpdmVyLsKg
DQo+IFdoaWxlIHRoZSAnYnVzeScgdGltZSBzdGF0cyB3ZXJlIGFscmVhZHkgcHJvdmlkZWQgaW4g
cmVhbCBtaWNyby0NCj4gc2Vjb25kcy4NCj4gDQo+IFNvIHRoaXMgcGFydCBmb3IgJ2J1c3kgKyBp
ZGxlJyBzaG91bGQgYmUgYWN0dWFsIHRpbWUuDQo+IA0KPiAoMikgWWVzLCB5b3UgYXJlIHJpZ2h0
IGFib3V0IHRoZSBNTE8gYmFuZCAwIGFuZCBiYW5kIDEgaXNzdWUgZm9yIHRoZQ0KPiBzY2FuIGRv
bmUgcmVwb3J0IGZyb20gb3VyIEZXLsKgIEkgd2lsbCBmaXggdGhpcyBwYXJ0IGFuZCBsZXQgeW91
IGtub3cNCj4gZm9yIG5ldyB1cGRhdGVzIG9uY2Ugc3VibWl0dGVkIHRvIHVwc3RyZWFtIGFnYWlu
Lg0KPiANCj4gVGhhbmtzLA0KPiBNaWNoYWVsLg0KPiANCj4gDQo+ID4gSGksDQo+ID4gSSd2ZSB0
ZXN0ZWQgYSByZWJhc2VkIHZlcnNpb24gb2YgdGhpcyBwYXRjaCB3aXRoIGZpcm13YXJlIDIwMjYw
ODEzDQo+ID4gYW5kIA0KPiA+IGZvdW5kIGEgZmV3IGRpc2NyZXBhbmNpZXM6DQo+ID4gDQo+ID4g
LSB0aGUgaWRsZSBjb3VudGVyIHNlZW1zIHRvIGNvdW50IHNsb3RzIG9mIGFib3V0IDggdXMsIG5v
dA0KPiA+IG1pY3Jvc2Vjb25kcywgDQo+ID4gc28gYnVzeSArIGlkbGUgZ2l2ZXMgYWJvdXQgMS84
IG9mIHJlYWwgdGltZS4NCj4gPiAtIHRoZSBjb2RlIGFsd2F5cyBxdWVyaWVzIGJhbmTCoDAuIFdp
dGggTUxPLCB0aGUgZmlybXdhcmUgcHV0cyB0aGUNCj4gPiBzZWNvbmQgDQo+ID4gbGluayBvbiBi
YW5kIDEsIHNvIHRoYXQgbGluaydzIGFpcnRpbWUgaXMgbWlzc2VkLg0KPiA+IA0KPiA+IFRoYW5r
cywNCj4gPiANCj4gPiAtIEZlbGl4DQo+IA0KDQo=

