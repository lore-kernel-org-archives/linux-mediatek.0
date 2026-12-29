Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 466E7606A330
	for <linux-mediatek@archiver.kernel.org>; Tue, 29 Dec 2026 08:16:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WzvBPYsU;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=UsMpNLx9;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=nQNAtlrY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DJwG7OXFYr9kOZl1vL7Zovthr/hhfsrAfu8FsFyXzSM=; b=WzvBPYsUbjMFzup6fqLnIynCSO
	9uiHJDr6tNmNEGTaKXgyiZiVKXgpMTgmyFHaBlz4Kjs8fKG+Mokf6yqZ0b4mL4BNAib8KIARVwHHp
	i97TEVbJ1uD4YrftWVAhtRd11P9QcUHDzSn3DI4AaIj5ejxM4+oknbCUaoKSMrvGyPZuoJI7pdi38
	NZGcJZCwfmxIYaFaWT3RPl5MpRZEHyFX0gq4imueR9ef26E1Vg2bzeG2sbmagTIpfKBpCgBsXpONq
	AryMLIE1d1p2m+cuBEnJ6/FW/GChoQSkYDdAqVR78EGIgc8R4rXr4jiNOiKdqAkvBe7SYhLQrz6T6
	dBEgHAXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiSNW-00000003aff-3uaY;
	Tue, 29 Dec 2026 08:16:18 +0000
Received: from [216.200.240.184] (helo=mailgw01.mediatek.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiSNU-00000003adg-2cA2;
	Tue, 29 Dec 2026 08:16:17 +0000
X-UUID: 197b0366036011f2a36277631523a8d6-20261229
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=DJwG7OXFYr9kOZl1vL7Zovthr/hhfsrAfu8FsFyXzSM=;
	b=UsMpNLx9itZjwUKZ8Od2Kyy12GI2kTe9jm3TbDbvSlK5kjsJ7o932ShjaS9tEEdZJB4EJ2xKFHFDhdzGGRHfrc9llaXekQOfduS+/zwjlhA+kFQIqdQj2YPCmN1E/qUycwf5gqpRzKF/XYkvHaKyVJeIh1bEwsTLLN43fPDo46g=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:298601f9-214f-4d58-9bd3-6a6171056b40,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:5321f428-3d5d-44d8-8341-7b56beda557a,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|136|160|836|865|888|89
	8,TC:-5,Content:0|15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,
	Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BR
	R:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 197b0366036011f2a36277631523a8d6-20261229
Received: from mtkmbs14n2.mediatek.inc [(172.21.101.76)] by mailgw01.mediatek.com
	(envelope-from <ck.hu@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 181058701; Tue, 29 Dec 2026 01:16:08 -0700
Received: from mtkmbs10n1.mediatek.inc (172.21.101.34) by
 mtkmbs13n2.mediatek.inc (172.21.101.108) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 29 Dec 2026 16:16:05 +0800
Received: from SI4PR04CU002.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 29 Dec 2026 16:16:05 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PhQUDKLw8UNiCQPzBNUX4GwndCzo8BU34sXw7wLu/ANZdb8BB9zfo7dcNVpTskVXZvp6SUNkBtyZtGSCG2rRRrCqexuqI3Pg1myfRULNAwkrgAkuxMekQ+LC0ixG4V2gOhKpO4VEoHAGMqLYiqnc4tFg41a8jn/DuuHWOESlZ+cBMfJafxpcu/RlpCdcmFP+ssAa6RH9G2g8Jn92BS4BUxks5n9db+OIpBRvA5BfRcSwBDYh90ftEuWNBJcE+eX/VMalnHZU2bBpnwqccpotrN2eaGc4vtjrg+iGS7H9ju4zc5T4SHjDRBCc3PcvMMXfqjE8Xcy6NmZYE1oAUYLVbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DJwG7OXFYr9kOZl1vL7Zovthr/hhfsrAfu8FsFyXzSM=;
 b=xtoFRum09YHkBxdUgyFApNPUZlU0R2sfXHIOPuUkO1PMlqLfIX+7VutXPmlhDV/aI+u3x+T1RHhjQwQrCqg2X02Tkwn7/oMrD2v5G6/btJkWWD/tpBuTnqERBBhles9FV1c4BmX1/5/3L2hs7eZZsRaPRZxmYnn8nQLEUrloSe4h6U70B6snpE28PumCiUuYOmBav/vMqWmMKSTwQPiQVDWoaTK47xQ1655u4ddN60+YgG886DcFHi4XjJ6K+RYcYAKjQ//fQGc+zat2cYmxt00pT2AmvomKDNqNRW9XUnX0U7m51Lwu4fGkx+Zh9ZW5QvGi6AeNVOP1qFZgXptbCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DJwG7OXFYr9kOZl1vL7Zovthr/hhfsrAfu8FsFyXzSM=;
 b=nQNAtlrYkDK1CypvzW3Lmrve91XsRXDWHIrHqL5jj5YeY9WxB8RPL5TLq27Z18uJKtcLDZFyQIAjNWR87SMYlSdrrN2dNfsqbK3t1gvs00I02aBE1NiS7SKSHp8NOrwg75KxxVsuzVmP6MctQpN6SE4IUXRouXvZ68+oKJnbo9s=
Received: from KUYPR03MB9902.apcprd03.prod.outlook.com (2603:1096:d10:91::20)
 by KUZPR03MB9557.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 29 Dec
 2026 08:16:03 +0000
Received: from KUYPR03MB9902.apcprd03.prod.outlook.com
 ([fe80::9598:2e59:20dd:960b]) by KUYPR03MB9902.apcprd03.prod.outlook.com
 ([fe80::9598:2e59:20dd:960b%3]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 08:16:03 +0000
From: =?utf-8?B?Q0sgSHUgKOiDoeS/iuWFiSk=?= <ck.hu@mediatek.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	"chunkuang.hu@kernel.org" <chunkuang.hu@kernel.org>
CC: "robh@kernel.org" <robh@kernel.org>, "tzimmermann@suse.de"
	<tzimmermann@suse.de>, "simona@ffwll.ch" <simona@ffwll.ch>,
	"mripard@kernel.org" <mripard@kernel.org>, "kernel@collabora.com"
	<kernel@collabora.com>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>, "maarten.lankhorst@linux.intel.com"
	<maarten.lankhorst@linux.intel.com>, "dri-devel@lists.freedesktop.org"
	<dri-devel@lists.freedesktop.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "conor+dt@kernel.org" <conor+dt@kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "p.zabel@pengutronix.de"
	<p.zabel@pengutronix.de>, "airlied@gmail.com" <airlied@gmail.com>,
	=?utf-8?B?SnVzdGluIFllaCAo6JGJ6Iux6IyCKQ==?= <Justin.Yeh@mediatek.com>,
	"matthias.bgg@gmail.com" <matthias.bgg@gmail.com>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>,
	=?utf-8?B?SmFzb24tSkggTGluICjmnpfnnb/npaUp?= <Jason-JH.Lin@mediatek.com>
Subject: Re: [PATCH v2 45/46] drm/mediatek: Add support for Display Image
 Resizer (Scaler)
Thread-Topic: [PATCH v2 45/46] drm/mediatek: Add support for Display Image
 Resizer (Scaler)
Thread-Index: AQHdE4ZqmIbZi+4zQEG02e3jmNR617d0sqIA
Date: Tue, 29 Dec 2026 08:16:02 +0000
Message-ID: <72724bea959d2987a026027c8dfdd5f20115d28e.camel@mediatek.com>
References: <20260714114414.184512-1-angelogioacchino.delregno@collabora.com>
	 <20260714114414.184512-46-angelogioacchino.delregno@collabora.com>
In-Reply-To: <20260714114414.184512-46-angelogioacchino.delregno@collabora.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.52.3-0ubuntu1.1 
x-ms-traffictypediagnostic: KUYPR03MB9902:EE_|KUZPR03MB9557:EE_
x-ms-publictraffictype: Email
client-request-id: 6f3bcd4c-8ace-46c8-9c85-d1ff2a826c46
request-id: a029508d-f87b-42ec-31c0-08df6583faae
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|376014|7416014|261223233116899003|1800799024|42112799006|5023799004|11063799006|56012099006|4143699003|3023799007|18092099006|18002099003|22082099003|261022075727099003|261102123227099003|261022115727099003|261026121527099003|261021121427099003|261021123027099003|10067099003;
x-microsoft-antispam-message-info: m5doV69YnK8dzdtGmG+hkK8cZdgMeFfO6i4DGdnuagzVgeeme+nEYtXnNYB5gnn0hGk0vAciV/qg3bfmi0sRVIuPLpyBzqsli6oOxITF/DRasMFmez4Mas5vCuzkz5BQYVRz57Aw+aCI3y/dm3pI/x2ype+kVCbzf5kybmbknQ+O2ptyougZHL4ew7PCdh5lsSX5ZDJ4Vv4HJFRBVIzxz4pSJm+iGp1X/AM3QdFmC1AJ5nyoB45uhfVZ5hjKqAdbCIFnjXWSYEXtheb2LM/j1gpdhiPBIKaoLEgi0CGIwX96Pa+x/FxRd/XcsgtWIVHVAbgx6XViheFfhZmEYJQ8AgctJLY5tDUMOfzmCJG09e8gnk6Pi2GYzvv2/K9ygnDp49DynD6Mu0b+NWUOuzhDLa+hWJBVzWzvQeMiNL/T+OL9kUc+QJb0xuKcQLtYmpYN2ZlmorK+GzcWS13OMBihGed3nCtcgQIF8xENfgWLT0gR30ooCUXzh1tfNKGL8YM+UhMdKsmrCd9RtCKeoXFFEqpAtzHCKQDJCrFfRw2oEupGGQLSgQNvUK2OLnTVE+R3YmF5U+tOl+nSS/jRHoes+Ug2HtkhTk+Iq/stB/P4jtKd8MMrt77tlGwjGqL3S86LYnlL2gEI88Rke+YoTMcwu8OtCk0h/9O6QIrh9LVKqOc=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(261223233116899003)(1800799024)(42112799006)(5023799004)(11063799006)(56012099006)(4143699003)(3023799007)(18092099006)(18002099003)(22082099003)(261022075727099003)(261102123227099003)(261022115727099003)(261026121527099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?MmRxY00vVm14Qm5KU3F6ZUU3UkxNbFVCRUJvd0pERVR4Q3FOUEQvVXowS3FK?=
 =?utf-8?B?ZnhjQ3J4VU11S1AvZnRGWDVoZ2I3L29TeER1blFxKytCWUt3UjNXTUlUNy9z?=
 =?utf-8?B?dFNkcnE5a1Y2L1VjM3h5SVpsUUNpZTYrK3RGQi9vSG93TXlxRGZpd3hJeXNB?=
 =?utf-8?B?MkgxdnYvS2sydCtOK1NVL2o2V0FZcXZkOWFoMzNtaDNjZzZMekFJMC9IbXVI?=
 =?utf-8?B?WVlZV3l0V01xT1NCM0lpVnpKVGZERWlxVnZQTGNndFNYbEdSQmR6TjQvZFBE?=
 =?utf-8?B?SC92bllpek5ieHFkWU5zNW9SREFLSGRrbGd3YmJ6U0FpZGowQkEzYXZUekZz?=
 =?utf-8?B?U2RreWRMZDBGYzhnRE5nOFRCWjhWQU0yMEhUcEoyQXF3NlBVaXJ6Mk9aRjdE?=
 =?utf-8?B?dnQxQTRlOVo1OGxtZ05NclFSK3BON0NJVVVpSTNQMDNvTUhMTWoyMmdrV1gr?=
 =?utf-8?B?a1JJZEJUNmRCTjVBeGcvaXI1NTQ3WWZ0TWlvc0kwaDFlQ0ZTWEJ2NnA2NVV3?=
 =?utf-8?B?Q0VrN1pUV1pwZ0VFdzdZS2VUczdFNXpZVnJWT2xGVmF3OUxNVHlMODE2SVdm?=
 =?utf-8?B?ZEFCWHA0K1BaVlVXc0ZVa20xWnBvVnl6QlBQMXdmTWNmbXVFRURlRmpZc2xl?=
 =?utf-8?B?RTkzb095QnlMWHhXcXZ4ZzYvUGd4aWtuWEV1cHN5S1gxNSs0YU9BQXhEajRm?=
 =?utf-8?B?djlvSjNpOTRFRGhjTDZYTkJERU0xRVRNdjk0Ti9zajI3STVQVitNSjZUZ3B0?=
 =?utf-8?B?OWdKd2tncnR3cFZTV3M1SUR1TEtOa2M3YVkwR2h6aUZJSER6YzVlNnhWRm14?=
 =?utf-8?B?WGhCQjVvMnhDKys3Ym1QZUZEU3dmclJydmE4WFF2YmxWckNPSnFMUTJZelBm?=
 =?utf-8?B?UzFUMVpHVUlXeURreXdORytEZG5pVjFESlArbjlKa243eUVEYWRpM1NuV1JX?=
 =?utf-8?B?RjM3ck9zVUxMRkVmZndmMEJFbzEyWWdQQmxKZWpUWEdqdUNiSDB5UzF3eXJG?=
 =?utf-8?B?YWN3eExKdkg5c1VPc3AzT0JIcXpzRzV0ZFU5cnV6YlU2cEtEcGd3VWVxRXky?=
 =?utf-8?B?dFA5MFZYM01qUkpqYU1IVXNlVVk2aVA5MUhGbEl6K012ZlJMaWNRaU5Hd3lr?=
 =?utf-8?B?Yis0b3U2WnRVRnJIcWJ0eitnWVJ3ZXZmekdnalorb0VPY0J5ZXNnZVJJcW90?=
 =?utf-8?B?U1l5cVJNVEFyTmtNNG05Q0NIY0wrV0krMXR3QnBmUEVScWFVTjRKMXUwa25I?=
 =?utf-8?B?ZnZnM1AvQ1pQQzRadmtUcXp2MGZYK0Vza3NlUDZDYTE5K1dWaXQ3Ukdnenk4?=
 =?utf-8?B?V3J5dUlQNytRNUdXb3hjeFJQVnZoWllpMlBvaGUrMU1jTDFyaGQyK1N3Mm9n?=
 =?utf-8?B?RWFuVEVDSEw3ditZVmJNTjgxS2NiMnhpcUVNL0NZeVc4ZENWV2VURDRpTDgr?=
 =?utf-8?B?aGVKdCtNUXpiTUUzUDcyVUJaRDVRZVp2VnhvamlHUjlTaWNvZEk1R1RYWTV6?=
 =?utf-8?B?NXRhd3RBbkFBblhSZ0diT3JPN2t3UWdtZVBkalZ5VHVRYVhtQUhVSjR6Vm1m?=
 =?utf-8?B?eGI0VzlwbWJMQzZuT3Zjb3o4dTA1U2VQcURVN3hXcHIrVXkwRlptWnlOU3dM?=
 =?utf-8?B?M2ovVlFKRjFKblRrNVp3RmNtOThkZkNmdUVaY0hoQktNdkwvSzZGNUhPcUth?=
 =?utf-8?B?dmJ0NC9GWUh6OStGMzFJeUUrd3QrVGJLTHZUb2s4Vk5OWHdGbUtWeEltSVhz?=
 =?utf-8?B?RzVJUVlzWVhmR0Z3TFlLMHlZNlFxYjk1QzlNK2Rrckw2dlZ6K0JqWHMvaHNV?=
 =?utf-8?B?UlZJQU9SK2dGYU05VTN4SG5HaTM5VGdPK3ZYbExvTlBmeis2ejI0L2pjZkh3?=
 =?utf-8?B?TzI3dk9SMDVrcC9Bb0dENW5lU1hpdUxNL0ZHcDlwbitmVGNYR2c3SW80R2VZ?=
 =?utf-8?B?QVdKSk9yTVVmN0V3alczQURTczBrSmJVajF1QytqSnhUbjZTMDI5Sm81SElK?=
 =?utf-8?B?OW5CTEJYUnBrTWZMQ2czWllvM05MV01UcFBXYk1teXEzWHRJRmNtZUlGUW9p?=
 =?utf-8?B?N1NJQnhBaGVEa0prQW9PYW9tblpHT2d1ZFhUZHlGc1FiVkM4SnJnUFZYd0hM?=
 =?utf-8?B?SitHWHRob3RhRzVadHBsY1ltMXVuZVNvdmxSeFpKRmYzRW9sUGJHaC8zWnhY?=
 =?utf-8?B?WnAyWExjU0huM00vL1VRL0dtUW5Ra1ZoMXFkOEVsQ0NCQVRzZXpWam5OOHl5?=
 =?utf-8?B?RWJ0TFYxRzE3MWUxcUV0aExSODQzbkNhRDJ4MWhCTE1pVkpZSFFPaWpSOXRG?=
 =?utf-8?B?aURVc2N3SkorRG9BTythQWVKcnJUVGdTbC9zS1IyRzFOM3lDaVpEdz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <9BEACAD189C0E041B33B1C50213A9194@apcprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: XtxtESn0GN5RdbcHGqQKh9EYGJz+CR7PC9EiStnYeuiHWUzliVPQ0HEizglohfJShkbLcTOitSPdG3g39ufqBIspiBAtepw2pdeFytdleh6nbCfje0gsrCgkw90k+eK0RTAOO1BitbqFNSSfa+192ey0oEGbkaBTnz5oz4nnUVTLq0MHsswsWCnla9OzYfWFBo1X/pNcwM4Jz5DTic7ERriOtFndFtK2/XZRtsGTImf0QFo+gecq9cx4xwUAeN3U62b4+FwfcynTCJSleOORrWsbvOZ6GXACPB5g9epdtaYMJRmINvuAqAAgczZLv+hAEHwAodizfe/Iy0yQuDTIsg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: KUYPR03MB9902.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a029508d-f87b-42ec-31c0-08df6583faae
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 08:16:02.9858
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ZUA2v4lYC9Li2uuBzVRuty3sL8WFIFsDRhP9d7hHhvWev2MWENC6sZkRDVBogotpoTkagXRSXB91nkwiZzujLw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUZPR03MB9557
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_001616_685312_D3ACF94E 
X-CRM114-Status: GOOD (  10.54  )
X-Spam-Score: -1.3 (-)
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCAyMDI2LTA3LTE0IGF0IDEzOjQ0ICswMjAwLCBBbmdlbG9HaW9hY2NoaW5vIERlbCBS
ZWdubyB3cm90ZToNCj4gQWRkIGJhc2ljIHN1cHBvcnQgZm9yIHRoZSBJbWFnZSBSZXNpemVyIGhh
cmR3YXJlIGZvdW5kIGluIHNvbWUNCj4gTWVkaWFUZWsgRGlzcGxheSBDb250cm9sbGVyIElQcywg
bGlrZSB0aGUgb25lIGZvdW5kIGluIE1UODE5Ni4NCj4gDQo+IFRoaXMgaXMgY3VycmVudGx5IHNl
dCBpbiBieXBhc3MgbW9kZSBhbmQgdXNlZCB0byBwYXNzIHRoZSBmcmFtZQ0KPiBidWZmZXIgZnJv
bSBhIFJTWiBpbnB1dCBjb21wb25lbnQgdG8gc3VwcG9ydGVkIFJTWiBvdXRwdXRzLg0KPiBGdWxs
IGltcGxlbWVudGF0aW9uIG9mIGhhcmR3YXJlLWFjY2VsZXJhdGVkIERSTSBzY2FsaW5nIHdpbGwg
YmUNCj4gZG9uZSBsYXRlci4NCg0KUmV2aWV3ZWQtYnk6IENLIEh1IDxjay5odUBtZWRpYXRlay5j
b20+DQoNCj4gDQo+IFNpZ25lZC1vZmYtYnk6IEFuZ2Vsb0dpb2FjY2hpbm8gRGVsIFJlZ25vIDxh
bmdlbG9naW9hY2NoaW5vLmRlbHJlZ25vQGNvbGxhYm9yYS5jb20+DQo+IC0tLQ0KDQo=

