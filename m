Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06C70606A31D
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 08:14:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qVT3KEGG;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=pQyC0CqY;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=VP0kGbRz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bOS0I4JAdxlrVk4MAPWRh/RPEzUdkrdPDQ5Y6n8GW3k=; b=qVT3KEGGHJXt7t6mk9hXr8xnnx
	fs2BpXyigpA4VhZAaMe9SiUXWF3Y9/d8aihxtD4n3hMhYrJuFHxVT0bXjPlgK6ZcbZIJCPoaajHrk
	gVU9ALlp2Z8cORaYGDHZVqCE17VTJkYv/DY3BKLZNTNWRsqddi3+1nckJC1XaiIhrCRuA48Ro05MM
	QKQUobj69ncmfwcbdKkCjinbL+hoO59wxxlZC/Jlakf5+cF7o5e8+8/XgdQD1J16sPF83YFOspN9D
	cJDLsV8mkK55AgU61HdRUS4eLvEKmekO4jvtE1tEFTHL9N8Ajen/c7p4dn3UMxUkzLQutzOoQCkyf
	ARQyijCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCp6-0000000BC13-2es6;
	Wed, 09 Dec 2026 08:14:48 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCoo-0000000BBxa-3M19;
	Wed, 09 Dec 2026 08:14:47 +0000
X-UUID: 8ccdcbe0f3a811f1a170bf5142e12a73-20261209
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=bOS0I4JAdxlrVk4MAPWRh/RPEzUdkrdPDQ5Y6n8GW3k=;
	b=pQyC0CqYq8ZUbrxBRqAhIIH8960rT8kOEQkTaFK0wxP82ppLaq5DvehR6j687QzxbT8h+Kv+O74S0Wl3ktIzztIVpnccOH5TaO5rSWZgpJlOSdXiH0VEgrbxpAHHDPsv15cmRH0Cs2ojVjdg0qVkx9kWoC3y/LGjXgtBOoMWFsA=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:b5ab0c1b-a5c2-423f-bec5-e0fecb6ecf25,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:115b93cc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|836|865|888|898,TC:-5,
	Content:0|15|51|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:n
	il,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 8ccdcbe0f3a811f1a170bf5142e12a73-20261209
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by mailgw02.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 973895009; Wed, 09 Dec 2026 01:14:26 -0700
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 mtkmbs11n2.mediatek.inc (172.21.101.187) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 16:14:24 +0800
Received: from SG2PR04CU010.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Wed, 9 Dec 2026 16:14:23 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MpkgNmuvotRNa8udiTd+4//nQKj0sq1FZZx1q2Lmxh+2VmDCRa969mQIbNVanBG+mbZuteuRjCALfAI+nIeixSg/msuyOVdqhTrq1I7f7v9iayykwT9BNWg6d/rmUFZRe9G0n5jHQJ0RLdXDilvk14aJSvsm7H1Pvi2bZdLFQdAmNpLnz6AiejPocFa8b2n6Q/SlXMFPqaYfkdlVmBZYdFi3noxGr2pr2NG0U7lBkLone4TDl6jjV/TsGKmR/9PugLoBf+pCn7/udiS82kbNSDfK/X9Ks+jpxUoOlgVN2knjMbeYyIOi18c2Pm40R4GjQ6W27XLxQJedbJr1yP3g0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bOS0I4JAdxlrVk4MAPWRh/RPEzUdkrdPDQ5Y6n8GW3k=;
 b=XbGHdzm+6nhI9mbahOJY4CL0njvz2Ioe+WiZXFVF8OUzM5YKflSQP1q6JZ2et5s4GHGWpymWJDS0lZmA7hZJmXeXsR+qH4UUoKbVm1j4o0D21cOtnDC6sSIfkDgsELtM1FVmZ1CQiccJKk9v7BiLMP8gUfUC1SQGkoOymoctGLhkfeqVG0PLU8MWoAFr06bBjuk3h5iw5UKer7M2EyC6Dtghj5f/amFemTc7y2hobC5uvc6zixQohxjyGwNGtcNY+hnGsaOvO/J2qU2Kdh0D6NFpYklV8Wdli2+9BCRrU1L8ftyu5e/CzRn5FYSjtp+CajNYyGGjSwzf+Rz3Bf553w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bOS0I4JAdxlrVk4MAPWRh/RPEzUdkrdPDQ5Y6n8GW3k=;
 b=VP0kGbRzq3xqF3t2A2JfvMEG9T1469fdLLQ5fC2JnGgIcb3WM/1sZSqzu9NUAxUMUAFwCiAPnp6QbbOLFYG5kqpyPW11oC/wO2orHPewsr3ZJymQDjvl4TjuQsaEXP9T9mlF6NycMpIMwHKjoelHmBusOLGkNZJj6paNwrTH+tM=
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com (2603:1096:604:471::11)
 by TYZPR03MB8090.apcprd03.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 08:14:20 +0000
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02]) by OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 08:14:20 +0000
From: =?utf-8?B?Q2h1bmZlbmcgWXVuICjkupHmmKXls7Ap?= <Chunfeng.Yun@mediatek.com>
To: "mika.westerberg@linux.intel.com" <mika.westerberg@linux.intel.com>
CC: "konrad.dybcio@oss.qualcomm.com" <konrad.dybcio@oss.qualcomm.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>, "westeri@kernel.org"
	<westeri@kernel.org>, "gregkh@linuxfoundation.org"
	<gregkh@linuxfoundation.org>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, "YehezkelShB@gmail.com"
	<YehezkelShB@gmail.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "sven@kernel.org" <sven@kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "andreas.noever@gmail.com"
	<andreas.noever@gmail.com>, "matthias.bgg@gmail.com"
	<matthias.bgg@gmail.com>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>
Subject: Re: [PATCH v4 05/14] thunderbolt: Move rpm_complete bus walk to
 domain.c
Thread-Topic: [PATCH v4 05/14] thunderbolt: Move rpm_complete bus walk to
 domain.c
Thread-Index: AQHdhJNmjK2+OQvisUmCZz9LjgkCTLdUPgoAgAAjY4A=
Date: Wed, 9 Dec 2026 08:14:20 +0000
Message-ID: <63e63ab27093d0b0407bf49d80651c5f739d7d75.camel@mediatek.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
	 <20261205083342.4009278-6-chunfeng.yun@mediatek.com>
	 <20261209060740.GB210128@black.igk.intel.com>
In-Reply-To: <20261209060740.GB210128@black.igk.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-traffictypediagnostic: OSNPR03MB9677:EE_|TYZPR03MB8090:EE_
x-ms-publictraffictype: Email
client-request-id: 41a18f0f-8eca-420b-8117-ad64cecf5e56
request-id: d501eefb-c002-4be4-21fe-08df55cc6d66
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|376014|7416014|22082099003|18002099003|10067099003|56012099006|261102130727099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261009223027099003|11063799006|4143699003;
x-microsoft-antispam-message-info: mlcS5CaKO2azm7KHvlwqPkJNAD0IVjPsNlxhygnxKK4Wm8dVCAWdLvze7M/NboK9T/DzCQvJW0OcRe7aSvrFiHDdvW83cjMm9MSt73qLsnFneU0aLBhGRH/ABJx5glBBdy1YK4rcdDkPN/8WkP+A+lj8zQotCAkGicPat2/8UzN2RSoheRtYAbvROPexE9hhOETAXimIzauZRtsAsRW+LjphLL8RHy+is+zZxHRoAWyprq+2E5RDiQy+59KjSlJdovTnFADvLeKDybs/pe0pTT2k8G6aO231WYtzotzbeGdDZrxFDOnFechUSyYiwp+vk2zexkq3CdZoG87MqHlCpFjFPR3mPPT+CjNpdXB1i2Wp/mgjC1jF0H0M82q6v/u0V0Ey3a89pVXIPHVAIMiXqLx8zXitVPpaHnWjfI1O9ZxQ871zajEUqxHXE+6Ppq+WzkPg/Hu8+nWmSJ3GxW7IkpcLb3d+mwu6HRREeugcfUmsX80Wdyuzskxjdb0W1WvSOmz8iQQrxd1XDTWWAUYKVRpeNR5yNIAh2PMRIuR4mL5Doj4i4bPvdRA7PHK0ysbyKK9bwQo/LmZb9to4QuEp6rrytWG0g6SMispaVONGVCh7kHpgzPntFfpMFKbu7R1s4gsSJPtqg/ZCSfvXrNgFSLksBCoIY8FzVgn5Jkk5Rwc=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261102130727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NlZLSVpnRU8rZDduaGVSaVA0RGFST2dvTk91MEJTQ21kWmNKaW84UWV3c2xx?=
 =?utf-8?B?WG5pa21kUDY1RzRIays3RERSM1M2dTA5aTN6dFg2WDZvbi9qb2xEVFZjQ2Jz?=
 =?utf-8?B?N1JiOURoMjNCWEZrYTU4WUhyQTlHRUlFUCt6a1Rmd3pobkFtTFZzR2xCVnhK?=
 =?utf-8?B?UmNmU1VKSDBkVDlFUmkyTHZYZkRTakpDUVNhZGVYQWthREl4cGRNWGM0aFJ2?=
 =?utf-8?B?Tmp2T0FlVUh4SXJPVzZkVHlsL2lMUEI0cVhOa3p4MTI4N0FIYUhWSy91c0wz?=
 =?utf-8?B?NVorYzBpYlc4SE9kYndMTEZHNW43dVNmY0pZb1lUTlRuOWZ0bVhMaGkxY2V2?=
 =?utf-8?B?SGJSOUtKYU4reWpEMXVmTUQ5eCszc01teHQ3alJyY280WHQ5Z1dOVWM3ZHp0?=
 =?utf-8?B?L0tsWjQ1bVpYSWM5K1p4RXJteVZrQXJWWEhEVG82Uk1qd0oxZ0xEaEQvbEpx?=
 =?utf-8?B?ZE1DMnh6bUtNcXVMbW1FMWx3YlBQQVVLVzRwRWdrYko4azJlaXR2blJLWkNx?=
 =?utf-8?B?NnQ4c1RLM2JKZDNwOW8yVkpuUkZ0blRTajJ1dWtNNTE3b3gxYlZnRFFxOXNH?=
 =?utf-8?B?d1FYQStzSkJCS2l0TjJacGQ5VGQ3Vi9hNk1sWmJZZHhrWDZjMzZaT0RRcnlt?=
 =?utf-8?B?MkZ5SkVNYW5SVTdDWEQ2R0pMK1hQUitYQlk5MjNUclN3MjY3Q1V2a1dRK1Ax?=
 =?utf-8?B?N3BQcEFXaUx5T0RKVVZaMDhWeVZ5STAxMnRtZURReXdkZjdZZGRGdDZVRGNT?=
 =?utf-8?B?d1R3a1BBVURPV0taVlNPYzBheUZYazdvQWpQWWVYeVVkMmY3Y3hWaHo4VUR6?=
 =?utf-8?B?aG9BWjJmeXo3R0MwVk1rd2hDdmlTOWhZdlZEWFBSTHNWYVd5c3huc1VvZlVV?=
 =?utf-8?B?MTFid0EvVlFWZjFpNGxlTkJRSm92WVVnQ3N6algzdVRHdU1wVEpwTlhZOUI4?=
 =?utf-8?B?d2NzWEF4QjFpeW1JK3VFN0E0WDRYT2M0ZUdzWUhwZFcySGFNbWhyYU9ubXdC?=
 =?utf-8?B?cGNlUUwwWlgyWmNvMFFVaFVRSmtJM3NEZCsyK2k4aG1STjQvd2ErcWl6bWV3?=
 =?utf-8?B?NHNnaXh2TXNKaTNUZzlKTFM3anNhNlBTd0g5S0tGWktMZEZ6M1ptVGxQRHdH?=
 =?utf-8?B?a3dQcjNHVVJRZ3BBVVJFZTRmZ1A5eFgvUVdtRmV2MWRGeUR3eGRxTGhNdE01?=
 =?utf-8?B?QUhISnF5YVdiNSt0aTFhK1NRdFFrc3hReElyRWJ6a2hCUHl4OEdFMVMrbllM?=
 =?utf-8?B?NUkydFdTcnliRlorT2p4R3ZlSjUyRTJkbktQNVFZZm01cHRvV0VQNDFBSThp?=
 =?utf-8?B?UGYyS0pWODJhc2k2NStDdHVKdFlJYnhYOXNFQmJYM2VRTzJVSWh0Vlh4U09r?=
 =?utf-8?B?S0hZKyt3RnAyQ3RiSGgyQzBoQXhYd21jNXZORVhselhoUTZQNS8raDNYWXFz?=
 =?utf-8?B?K3VNNFQzTGt6aWYrUFdFTVJuRWtaZ2xsRUlsSjZJTFJIKzVjMjlOcmVKYkJl?=
 =?utf-8?B?U3QrL2Vua2RUY3I1Ni8vNmRPOXp4UkcxOWYxNEV0VDRCM0I5d2NCd1BXUzda?=
 =?utf-8?B?MW5GU204ZFMyaDZXcWYzMGZpTzdJa0pQQUpYV3ZTVERYQjR6RytMbjlMbGVZ?=
 =?utf-8?B?M1hTTHArakg5RzJuSlNvRm9mYzB4ZS9QNEgrZUxQYThaUlJxdTFmMjZVbmMz?=
 =?utf-8?B?QndIWDBTdlJnMWhLWEcwVE00VUVSMGxhTVNCOGo2QTNuaUZPZzlwNWtCSUFu?=
 =?utf-8?B?RXREQUtKMjZLbGxueTUzN0NHYVpkT0Uxc2hpYzFCRVdaVldFT3lEYnNoWEZW?=
 =?utf-8?B?NERRSmN2bW42QXJrYy9TcEZNRUhteWwydHhnVWtiMmlZV0I1d1NjczJLdEMy?=
 =?utf-8?B?NUU4ZnVBQTQweFYxK09TRUc1VGUwSVRDSUEyOXNkMExINzE3bWRFU0k1LzA0?=
 =?utf-8?B?NDRvUWVrSzJvV2p3a1ZUcThFazBVRDJ5MFFTYlpkOEsvd0NyKy9jTWFRTGt6?=
 =?utf-8?B?QkhoTGh5WnFCSXZzS3NIT1R1NmlNc1V0Y041bzR2cjc5VEhBZ1Q3Z0lQWFBG?=
 =?utf-8?B?alV4WldERzJkaWlPTUpYQ3cwbUIydGxkblJEWnI5dktudXg2UDg1bng0R25G?=
 =?utf-8?B?YlVtV2RmUDVLempjN0ExV1JWRXYwc0cwMUEwQWFnTUZQeVlyYXpIaTN1K2ho?=
 =?utf-8?B?SEpxeHBLNENYN1ZsU0xZOXBHZVpsUVRuYWZuOVkvaXBscEczdXc4RzduSVV1?=
 =?utf-8?B?UWZEQTkyTmpMTCsvQVlPd2VVbEJWQnFlSWsxME85eXRXSzBSZERTOXhKMTBJ?=
 =?utf-8?B?R1JPT0Jxa1ZScWNLVEF1WkdlVXhNcVJrNDRZTVhvcThqN0hwZHJBTnlFaGpJ?=
 =?utf-8?Q?OK9IKX5BYsfmmiY0=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <159453296FD69241BA4EFCFF50BCD57E@apcprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: QdPhhlnethHLDaC/t/OomfdYi1RDQVm64y41sJlIBXo13oxNPWUSNgvVI+q/YLhUIxOi6XvQv4Tq8qq7QTw/CA12oHZoMs6x5OaIRS7o1Xh73HX0lG7TSp8dUg2+9vGQ7ha4fLFMym+OrCMMsYmiSbW61+OR38yv1yWVIRhUGz4EReW7Ln2iwH0Eof4lQUUT+YxZcYW/X0d4HE/F13Cw96ojpGQa92OGGG1TPRG4HqpeKEA4ylU+j4Va2DddpNlLggf7ctCmPlqzL+Dm+PAzoM6OsbHZ44+uE7CPjkAhoAlfWG+r3rs5Rk8pD3LfC/HunFHc00wyN+c8nRnQG9BFhQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OSNPR03MB9677.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d501eefb-c002-4be4-21fe-08df55cc6d66
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 08:14:20.6796
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: SHwA2FWfpjAHao3DaQkVkc3qGYi5hEHOZELatGlMfT6cfDcbz37zEf7PvPrZE1aE3osR/Y/ylF4iNxkav/T11FlNsly8yEntisG5Ey8CvDA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR03MB8090
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_001437_510788_8E19D37A 
X-CRM114-Status: GOOD (  20.72  )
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksDQoNCk9uIOS4iSwgMjAyNi0xMi0wOSBhdCAwNzowNyArMDEwMCwgTWlrYSBXZXN0ZXJiZXJn
IHdyb3RlOg0KPiBIaSwNCj4gDQo+IE9uIFNhdCwgRGVjIDA1LCAyMDI2IGF0IDA0OjMzOjMwUE0g
KzA4MDAsIENodW5mZW5nIFl1biB3cm90ZToNCj4gPiANCj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVy
cy90aHVuZGVyYm9sdC9kb21haW4uYw0KPiA+IGIvZHJpdmVycy90aHVuZGVyYm9sdC9kb21haW4u
Yw0KPiA+IGluZGV4IDI0NjExZjA1YjNjZC4uMDc1ZTBmOGFmMWU4IDEwMDY0NA0KPiA+IC0tLSBh
L2RyaXZlcnMvdGh1bmRlcmJvbHQvZG9tYWluLmMNCj4gPiArKysgYi9kcml2ZXJzL3RodW5kZXJi
b2x0L2RvbWFpbi5jDQo+ID4gQEAgLTg4MSw2ICs4ODEsMzAgQEAgaW50DQo+ID4gdGJfZG9tYWlu
X3VucmVnaXN0ZXJfdW5wbHVnZ2VkX3hkb21haW5zKHN0cnVjdCB0YiAqdGIpDQo+ID4gwqAJcmV0
dXJuIGN0eC5uOw0KPiA+IMKgfQ0KPiA+IMKgDQo+ID4gK3N0YXRpYyBpbnQgY29tcGxldGVfcnBt
KHN0cnVjdCBkZXZpY2UgKmRldiwgdm9pZCAqZGF0YSkNCj4gPiArew0KPiA+ICsJc3RydWN0IHRi
X3N3aXRjaCAqc3cgPSB0Yl90b19zd2l0Y2goZGV2KTsNCj4gPiArDQo+ID4gKwlpZiAoc3cgJiYg
c3ctPnRiID09IGRhdGEpDQo+ID4gKwkJY29tcGxldGUoJnN3LT5ycG1fY29tcGxldGUpOw0KPiA+
ICsNCj4gPiArCXJldHVybiAwOw0KPiA+ICt9DQo+ID4gKw0KPiA+ICsvKioNCj4gPiArICogdGJf
ZG9tYWluX2NvbXBsZXRlX3JwbSgpIC0gU2lnbmFsIHJ1bnRpbWUgcmVzdW1lIGNvbXBsZXRpb24g
Zm9yDQo+ID4gcm91dGVyIGFuZCBiZWxvdw0KPiANCj4gU2luY2UgaXQgaXMgbm93IGV4cG9ydGVk
IHdlIHNob3VsZCBuYW1lIGl0IGJldHRlci4gUGVyaGFwcw0KPiB0Yl9kb21haW5fcG1fcnVudGlt
ZV9jb21wbGV0ZV9zd2l0Y2goKSAob3IgaWYgeW91IGNhbiBmaWd1cmUgc2hvcnRlcg0KPiBuYW1l
DQo+IHRoYXQncyBldmVuIGJldHRlcikuIFNvbWV0aGluZyB0aGF0IGZvbGxvd3MgdGhlIG5hbWlu
ZyBmb3IgUE0gY29yZSBhcw0KPiB3ZWxsLg0KSSB3aWxsIHJlYnVpbGQgaXQgYXMgc2FzaGlrby1i
b3Qgc3VnZ2VzdGVkLg0KDQpUaGFua3MNCj4gDQo+ID4gKyAqIEB0YjogRG9tYWluIHRoZSByb3V0
ZXIgYmVsb25ncyB0bw0KPiA+ICsgKiBAc3c6IFJvdXRlciB0byBjb21wbGV0ZSBydW50aW1lIHJl
c3VtZQ0KPiA+ICsgKg0KPiA+ICsgKiBTaWduYWwgQHN3IGFuZCByb3V0ZXJzIGJlbG93IGZvciBy
cG1fY29tcGxldGUgYmVjYXVzZQ0KPiA+ICsgKiB0Yl9zd2l0Y2hfcmVtb3ZlKCkgY2FsbHMgcG1f
cnVudGltZV9nZXRfc3luYygpIHRoYXQgdGhlbiB3YWl0cw0KPiA+IGZvciBpdC4NCj4gPiArICov
DQo+ID4gK3ZvaWQgdGJfZG9tYWluX2NvbXBsZXRlX3JwbShzdHJ1Y3QgdGIgKnRiLCBzdHJ1Y3Qg
dGJfc3dpdGNoICpzdykNCj4gPiArew0KPiA+ICsJY29tcGxldGVfcnBtKCZzdy0+ZGV2LCB0Yik7
DQo+ID4gKwlidXNfZm9yX2VhY2hfZGV2KCZ0Yl9idXNfdHlwZSwgJnN3LT5kZXYsIHRiLA0KPiA+
IGNvbXBsZXRlX3JwbSk7DQo+ID4gK30NCj4gPiArDQo+ID4gDQoNCg==

