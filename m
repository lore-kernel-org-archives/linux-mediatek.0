Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51BF2606A31A
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 05:35:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HPYZ7Ozg;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=UsElNIeV;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=e7GQeJYg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wvkXeWRubI3QCG176QfEzcHsgNfFpuCovNKknaVq6bg=; b=HPYZ7Ozg8ptuSWoSy7udIESGg1
	hywOGe3fSQJmZyMKBYefR1Q5EEexTVcd0OJYplw6NW9+gAe/YygGtTjNy0BcbYgPsmqdxH98vVSm5
	33TNxAc7sOt5yF/OXNNYzrs7kSIE5cUQlhKycZ+Q4zsn5ECoF+6IbrxpD6oq+o9ZA4QOn3X56JX1u
	pHU3d0+cv837dcRn/l5QWVozDrbgSsrYd9h0DvD42bmYmtU28+oaae9yY5cCXxp9v7qaLWM7RYp+E
	qqy3uyslVIwiq9FW73ClHFOcxXtqSBIaX8de0POqBee70mLr3Wrxas7Vj/c+mZZjFcRR6CwykGvb7
	AxJqfPhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbWo8-0000000DuAE-1pCD;
	Thu, 10 Dec 2026 05:35:08 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbWo6-0000000Du9X-0NSm;
	Thu, 10 Dec 2026 05:35:07 +0000
X-UUID: 6fb0a6aaf45b11f1a170bf5142e12a73-20261209
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=wvkXeWRubI3QCG176QfEzcHsgNfFpuCovNKknaVq6bg=;
	b=UsElNIeVzTKZJNdDWzKS3nldWKZ7bPRpHT7JM/qgApB/JDTs6n7MvZ6bDZrNGR60av2sc6bzhkYuiizjIEcOtj9Ie5nscC33z9XelxFrOM0ztE7Xbt8bqBOtZIT2SKhLY04+t/6bv5DaiWlcZwkUNdIPffgToYqd2Ax+g8Buecg=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:1b6d30ef-2709-48e1-9b6c-d6d52870f9dd,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:f94524d4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|836|865|888|898,TC:-5,
	Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:n
	il,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 6fb0a6aaf45b11f1a170bf5142e12a73-20261209
Received: from mtkmbs09n2.mediatek.inc [(172.21.101.94)] by mailgw02.mediatek.com
	(envelope-from <ck.hu@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 25252673; Wed, 09 Dec 2026 22:34:57 -0700
Received: from mtkmbs10n1.mediatek.inc (172.21.101.34) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 13:34:55 +0800
Received: from SG2PR04CU009.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Thu, 10 Dec 2026 13:34:55 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j63CjqfrjO7yJq9UPvn7tM/zZFGNkWeg5a1Kb8wzHvZAPLPv+r0k4M2DjI0uupTsoQn9fgFAGw1MOyItxdPEHs2xPh/q9drzvGSgZs3bstCLlx9X6Hxx8zs36fhqRwsqwtCKyD5LetZFeQU7Z+TmtuGuXWriAH1YbWuoMAAnn7uBwWdFrq7i++boj1s9S2n67IIGia3sctzalc/FJf9LA9tkgHKUjVGvQvfx7VOrOx7qJakSVdrWxq5ZVwbBTGxT4BoXz912yn2FOM/WebrmMwbO/Bo16uKVZEukYWkmHNd00k23UCfCFmsYkmwiRCW1nG7REK1thGHP+sxjNTeSmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wvkXeWRubI3QCG176QfEzcHsgNfFpuCovNKknaVq6bg=;
 b=kHXjzCrK4lGzhCKap+s/UKGPf9r7COSSmfO8WmI4iToXukSNgPplWwhSLv3+o4sclRhGnLdbuOXwYQ+b+FQURsJp9N1IHYKqIrB1S0KEh6o/isTP1C++LFEMw9RFVmIfLu26guWfgj0lpOLc37p/blCkcN2UkBF/8rXVSb9+zaU3vZH4YN6cSIMye3CuZZkhvuJq0+UUS5zr/KGbcChM7ojq1wxcVhyZsNKgA1CkmaXFEo7jnPEU4WNj5GJlB1SXFridFwEKhlpj/0VpOcDnR0aKE30lVyCsBhUlEN3wuV4O5CyNEdmQF2ii4bc+qLYUyk7kT91kBVgkbUVG5jCYnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wvkXeWRubI3QCG176QfEzcHsgNfFpuCovNKknaVq6bg=;
 b=e7GQeJYgvUYhcMPN9FtjDV4AnbywuuG579UTY4P7YoOul4l0K0Oz48DASy0oHt/dwlfEeBMRCVLtbqGi1aoFEWgjzLIgGyrSkILj6KwRZ6kmMrjIc5eWcA6bB7qIz3xYbCCF6/e3grZZalIUa05OPiAqDG70MX01CQ1SkjcVfJw=
Received: from KUYPR03MB9902.apcprd03.prod.outlook.com (2603:1096:d10:91::20)
 by OSNPR03MB10565.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 10 Dec
 2026 05:34:52 +0000
Received: from KUYPR03MB9902.apcprd03.prod.outlook.com
 ([fe80::9598:2e59:20dd:960b]) by KUYPR03MB9902.apcprd03.prod.outlook.com
 ([fe80::9598:2e59:20dd:960b%3]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 05:34:51 +0000
From: =?utf-8?B?Q0sgSHUgKOiDoeS/iuWFiSk=?= <ck.hu@mediatek.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	"chunkuang.hu@kernel.org" <chunkuang.hu@kernel.org>
CC: "conor+dt@kernel.org" <conor+dt@kernel.org>, "robh@kernel.org"
	<robh@kernel.org>, "tzimmermann@suse.de" <tzimmermann@suse.de>,
	"simona@ffwll.ch" <simona@ffwll.ch>, "mripard@kernel.org"
	<mripard@kernel.org>, "kernel@collabora.com" <kernel@collabora.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>,
	"dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	=?utf-8?B?SmFzb24tSkggTGluICjmnpfnnb/npaUp?= <Jason-JH.Lin@mediatek.com>,
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "p.zabel@pengutronix.de"
	<p.zabel@pengutronix.de>, "maarten.lankhorst@linux.intel.com"
	<maarten.lankhorst@linux.intel.com>, "airlied@gmail.com" <airlied@gmail.com>,
	=?utf-8?B?SnVzdGluIFllaCAo6JGJ6Iux6IyCKQ==?= <Justin.Yeh@mediatek.com>,
	"matthias.bgg@gmail.com" <matthias.bgg@gmail.com>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH v2 38/46] drm/mediatek: Enable bring-up of
 multi-controller CRTC paths
Thread-Topic: [PATCH v2 38/46] drm/mediatek: Enable bring-up of
 multi-controller CRTC paths
Thread-Index: AQHdE4ZvwMEzlKT2qUyMMP5noL5f/LdVVi6AgAAyIoCAASD9gA==
Date: Thu, 10 Dec 2026 05:34:51 +0000
Message-ID: <182aeb651723767c44da14e5f79a350ac2abe08e.camel@mediatek.com>
References: <20260714114414.184512-1-angelogioacchino.delregno@collabora.com>
	 <20260714114414.184512-39-angelogioacchino.delregno@collabora.com>
	 <17aec3bcd6ace7f32b4196cd7d4beac7893f4057.camel@mediatek.com>
	 <23a116cd-f489-4099-b787-0aa0678c81a9@collabora.com>
In-Reply-To: <23a116cd-f489-4099-b787-0aa0678c81a9@collabora.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.52.3-0ubuntu1.1 
x-ms-traffictypediagnostic: KUYPR03MB9902:EE_|OSNPR03MB10565:EE_
x-ms-publictraffictype: Email
client-request-id: 1812529b-7678-4af5-b316-2254d542f6ba
request-id: d4020ef7-e5f3-41ac-8d0f-08df567f505b
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|42112799006|366016|376014|7416014|1800799024|56012099006|4143699003|11063799006|18002099003|22082099003|10067099003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261022105027099003|261021123027099003;
x-microsoft-antispam-message-info: we5MjreHMvKMfZ74eCmN/kKy2Z2ZylMuqwHrz3YBUjO7YnDQ9hilEf6Pmb1qt7RCaobqSYAun8hYGA9/E7oiPEybTpmPDcPneqhp5WAZ4d+nvd4GlJGM3eFzV+fB7Am9q0dRA+/W3UXOObsYN+izFip3EClydUfp6qUXyuH7iLJKOvlFQ72MnFqDEhMnuTNnMQZokXmkuCmDe4Xkl2CcMIRLY0uZDpg1ezBS0KTjKwLxzdI8gjyJ/X7LvPcqQ/z7QaZiOL5FsfqAlGdTVbMdUphuRXXn2CR6dGuu2PpI/C9cturcdZs+b/5+4tZ7P7ORzACvEoQiI0154AlEMgnyL/uWwi0qVuezjwMFqjG/a55aIjDpFb5Picek6ACnDBBaNlWl0hlS9XCIeh7yZIVjdioUjRSQhA5qltAsowyDEjbhDyb0oF+n9j8kwRPnKZk1E7C7k8ZW9mgvQuBTDRoyxVE+bh33ZKAWUGNWCvI/5YB3qPQrapq44Z0noOAnlUvcjvrItbbJKpA8ifxreK9fAPN7RVDql36rlConITvoBO2expto50hr30Y/RTSBXsNWLc6SdfshFaVXboIzgcw6I19MseLMBhJiE3uZIjgvutLPVKEpkckCiMQQhfT/y2Topsy1Bh3s6api5MkL4Cw9zhEXP2qPvg5p5u9nCR38Ay8=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(42112799006)(366016)(376014)(7416014)(1800799024)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021123027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?eCtiWmtEcklSWmdwN3Znbmp6b0NsckgvMGY2eTFmQ2lVV1VkZ1FlRFRNUGhS?=
 =?utf-8?B?Snl2c3hvdU1UL0JOaWpTVWcwWkw1NHFWL0orNUZuQnVwcUxsTElhcnV0NEs0?=
 =?utf-8?B?S0tIVmtQMEc4dVhRR1hFcXkzTWFzNm8wYk04enVET1R0M3ZlYVY3aGxoQlZD?=
 =?utf-8?B?eDlVaVh1dE9nS3VTQVd2Tk5LNFJnNW8zbDZrdkUxbFZqVzR1UC9mRkhyVU0z?=
 =?utf-8?B?cDZITDZtQ0tZZXJ1dnI4UjRzYkkwYXdNK0xQNzQwVE9mMUVlMW5yYjRidExu?=
 =?utf-8?B?Z0k0a0haaGpXSTF4TUc2eWJTVWxkeXMrMjRiWkpsZ1p2ZEVlaDZrenIvczRx?=
 =?utf-8?B?aVhPaGlYN1Q1Z0xOcndVK1ZxV1RoZHVDK05UVndaaGp6LzJnSlNRYnJrZmla?=
 =?utf-8?B?SkRKazJMN2thaWlzK2hUUGZyUWd5eXZ5ZUxNZ3BoQ1dsZ1o0S29kSFpRSHJp?=
 =?utf-8?B?NHg3MFpCUWo5dWQ5czBJOFBTa2o4dHNlM0hnbVlNRkxORWpwRkVMZm52Qlpp?=
 =?utf-8?B?azNwWGsyZXIyL1pIUEZiY0xPUi9ZelFFWUp3WVJLQnZnYkpYQzdWelQwZHl0?=
 =?utf-8?B?MGxaWDhSdC9nU2RYaVRXbGkwV2RrbzNOZjlHNUNtT3V6QzFXQUswV1I5WjVj?=
 =?utf-8?B?NHN0aXdEdUtoMHZQbVdiUVFOcm81a2xqYWc2VndQcGE0V0t0VlVVa3B2TlNO?=
 =?utf-8?B?NXVJKzRmTDZJbEFFbWNsMFQ1ajN3VUIrRzZSemNpZ1BPTksxWXRuZUNlU1Y0?=
 =?utf-8?B?TmFnZXhnR2JhV3Z3WGZFc3FEU2lOQ3ZhRHVJdjB0RFh0Y1dtRGFBM0NWZmh4?=
 =?utf-8?B?bGpoQzR3YVFtd2c4MzhLY2M2VVZKRmF0ZS9hZnUrZGlCbXFWcm9kUkE3SnV3?=
 =?utf-8?B?STl4RW1ZdEpRdkQ5UUE5bi9ZeDVOa0RJd0VXY0lydWpvL1A1TDUyMDdZcXRI?=
 =?utf-8?B?N1RaMThMelpqM3dTVU1nTUNucllNVHdPSEFFM0tCOTEzblFrNk15Z2Vya3FQ?=
 =?utf-8?B?MFVLRld6cWY5eW9lcXBTYVB6MUNaTFNFUXFOTjBrV2QzMHJseDgvamthZzdE?=
 =?utf-8?B?MTROd2wvTFVaTHl3cXZOZmdOU3ZPb01Ka0FhWENHY3VzZHJNaGJQRHhiZnlQ?=
 =?utf-8?B?ZExWbTJWUXNoYnRiby8xekh3MkR1b3I1TWRXSEk4eGN5R0VYUkl4aDBKRURw?=
 =?utf-8?B?d2V5Y0VtelZRNWhtMUZLZGFFUytkUG9DNm96c3hBZzZvSDI0Um50cDJJM2w0?=
 =?utf-8?B?d2RIWW45SUtsaU44dE5aa0RpVWVHRjAxaDd3Nkw5Nk04UzhCeUJqQksweFN0?=
 =?utf-8?B?OGttbVl0TzJxL0FubUtUa0lRcHZhSHhvN2ZQdi8xMU9LRWE5OTZhQUZBYUpl?=
 =?utf-8?B?MmtUY2F3MlMvRjhkZzJJa0pGSURIdmdsb3h0QllkM0ovTmEyNHREcWlYR0Zz?=
 =?utf-8?B?bFpPRVF4Rk8rTUdEbDZtcTIrRFVBYWhDODBMazlWZVZOQVAvd0ZSdDJ1WlFM?=
 =?utf-8?B?UHVYUWlscUFUeE50V0R5Tm54UVU5WXlHV0xoSStZODdCbzVuR3RMbWUxZGJk?=
 =?utf-8?B?dU80YmJnMmx5SlVRUXJ2bmVpUEZYYVNGV1ducy85V0VIdEhXcmc4eExOZlB3?=
 =?utf-8?B?UjNFcmlEZlhKdFZ0SHoxTElmQ1BVcWx4TGpBYzJLVU9BcEpyRGI4QkI4VkdC?=
 =?utf-8?B?aytRdTdtMTh1U2VFbDlDRXhnTlBiaUdDMUZqY3ovK1ViRFpEa00rdVQ4Zml4?=
 =?utf-8?B?M3Z4Mml1MXhsSjdlRHduWnF2bjhyVUF0OTBrSEROMFE1N0lPUnpNeDAzNE1G?=
 =?utf-8?B?dGwrdHY0VUh1dHJSL010VzVkK1gxMjd0NHJSVTVKanpabk50c2N5cXRqZjJo?=
 =?utf-8?B?NEh2Y21kcDl4MjEyM2RndlFPUU5kTDB0bFRxN2duWXNpc2VZdzNhL2pNMVdu?=
 =?utf-8?B?dDB2K0xIcXplSHlDMWY4bktKUnBneVNXOHVDSTA4MVB6YW1UQWVvOWtYRU9r?=
 =?utf-8?B?dmExRklIbWVzTTdvQm1lSmRGMGljcmdhaXUwWXphZk5RL1RrTlVWeTFHZWFl?=
 =?utf-8?B?ZmVhQWd3NS9pMkdlNkN2Um4rZmk0Ym5BdERYMDZFSk9QNHJMbVcxbHF0UGtD?=
 =?utf-8?B?UnJ2dUhQd3ZwOFJ1VWFTSm9laVlsbExBMEs4WlZoT0NsMXpWL0cwaU5QWDZH?=
 =?utf-8?B?ZFBDYlRwTUZLSFF6cThnMitDWWNRc0hFTnhUWVNIcnB0NEYrVmNMZ1Nac2ZH?=
 =?utf-8?B?K20yMElxSFVCejQrZktmZ1FiKzNLdkNKUEpLMk5KVUtGRTNqQ0M2MjBXQ04z?=
 =?utf-8?B?aDJuekMwTVBvOFFRQ2lSZ3hQZk9qZEwwbG5XVHpwR3B3TWxHMEgydz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <4D9F4403435C9D41AC9E6BE349956CE4@apcprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: g+w0eP0eWq2RrdJP19TElwV/MOEROUmBq+6yu4peVu+9ry4XxEFwmPGDVrnePlVcBq92L4MhwMlI7dsbcrQTtntLe40Mc5YA+nGXOUYpfUGFpz00T7maNTKlwm7GMEU/mZy4qbdYCGsSCVml/AUaNJSCkGRO2h+enT7zW/MyZog2QUn6NHbkOm4A4XU9hK9otJtNO7iBEMLuX7SRsAsjPHayBk3Ra7AmrTQPzSbkYRjNpv9eN1nn1lcRcd7fIsn6BEX9454mJ2VVte14CrAlCaYrmvCg25M/mD+kNdmcU+6dbl2YjSuyUUh4S9EuiJ68ryKpLH9pQpr6cTfHe1I9HQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: KUYPR03MB9902.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d4020ef7-e5f3-41ac-8d0f-08df567f505b
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 05:34:51.8277
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: EoDISeakIBvAy/FJbt567oBcSPuyapv6oBOqUxy+zTFOqUiIJ67ft62bU+xTojI0dzpc5px/XocoChAWkg3kWA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSNPR03MB10565
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_213506_154398_E20EB6EF 
X-CRM114-Status: GOOD (  18.61  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCAyMDI2LTEyLTA5IGF0IDEzOjIwICswMTAwLCBBbmdlbG9HaW9hY2NoaW5vIERlbCBS
ZWdubyB3cm90ZToNCj4gT24gMTIvOS8yNiAxMDoyMSwgQ0sgSHUgKOiDoeS/iuWFiSkgd3JvdGU6
DQo+ID4gT24gVHVlLCAyMDI2LTA3LTE0IGF0IDEzOjQ0ICswMjAwLCBBbmdlbG9HaW9hY2NoaW5v
IERlbCBSZWdubyB3cm90ZToNCj4gPiA+IEludHJvZHVjZSBzdXBwb3J0IGZvciBhY3RhdWxseSBi
cmluZ2luZyB1cCBhIGZ1bGwgY3J0YyBwYXRoIHRoYXQNCj4gPiANCj4gPiBhY3R1YWxseQ0KPiA+
IA0KPiANCj4gLi4uLi5zbmlwDQo+IA0KPiA+ID4gKw0KPiA+ID4gKwkJCS8qDQo+ID4gPiArCQkJ
ICogSWYgdGhpcyBpcyBhIG11bHRpLWNvbnRyb2xsZXIgcGF0aCwgbGluayB0aGUgZm9sbG93ZXIN
Cj4gPiA+ICsJCQkgKiB3aXRoIHRoZSBsZWFkZXIgY29udHJvbGxlciB0byBtYWtlIHN1cmUgdGhh
dCBhbnkgY2FsbA0KPiA+ID4gKwkJCSAqIHRvIFJ1bnRpbWUgUE0gYWN0cyBvbiBib3RoLg0KPiA+
IA0KPiA+IE5laXRoZXIgbW1zeXNfZGV2IG5vciBtdXRleF9kZXYgaGFzIGRvIHBtIHJ1bnRpbWUg
ZnVuY3Rpb24uDQo+ID4gUmVtb3ZlIHRoZXNlIGRldmljZSBsaW5rIG9yIGltcGxlbWVudCB0aGVz
ZSBwbSBydW50aW1lLg0KPiANCj4gVGhlcmUncyBubyBkZXZpY2Utc3BlY2lmaWMgb25lLCB0aGF0
J3MgdHJ1ZSAtIGhvd2V2ZXIsIHRoZSBnZW5lcmljIG9uZSBzdGlsbCBzdGFuZHMNCj4gYXMgdGhp
cyBpcyB1c2VkIHRvIGtlZXAgdGhlIHBvd2VyIGRvbWFpbnMgb24gOi0pDQoNCkknbSBub3Qgc3Vy
ZSB3aGF0IGRvZXMgeW91IG1lYW4gInRoZSBnZW5lcmljIG9uZSBzdGlsbCBzdGFuZHMgYXMgdGhp
cyBpcyB1c2VkIHRvIGtlZXAgdGhlIHBvd2VyIGRvbWFpbnMgb24iLg0KQXMgSSBrbm93LCBhZnRl
ciBkZXZpY2UgZHJpdmVyIHByb2JlLCB0aGUgcG93ZXIgaXMgYWx3YXlzIG9uIGlmIHlvdSBkbyBu
b3QgdXNlIHBtIHJ1bnRpbWUgdG8gY29udHJvbCBpdC4NCldpdGhvdXQgZG9pbmcgdGhpcywgd2hp
Y2ggcHJvYmxlbSB3b3VsZCBoYXBwZW4/DQoNClJlZ2FyZHMsDQpDSw0KDQo+IA0KPiBDaGVlcnMs
DQo+IEFuZ2Vsbw0KPiANCj4gPiANCj4gPiBSZWdhcmRzLA0KPiA+IENLDQo+ID4gDQo+ID4gPiAr
CQkJICovDQo+ID4gPiArCQkJaWYgKGNvbnRyb2xsZXJfcHJpdi0+bW1zeXNfZGV2ICE9IG10a19j
cnRjLT5tbXN5c19kZXYpDQo+ID4gPiArCQkJCWRldmljZV9saW5rX2FkZChjb250cm9sbGVyX3By
aXYtPm1tc3lzX2RldiwNCj4gPiA+ICsJCQkJCQltdGtfY3J0Yy0+bW1zeXNfZGV2LA0KPiA+ID4g
KwkJCQkJCURMX0ZMQUdfUE1fUlVOVElNRSk7DQo+ID4gPiArDQo+ID4gPiArCQkJaWYgKGNvbnRy
b2xsZXJfcHJpdi0+bXV0ZXhfZGV2ICE9IHByaXYtPm11dGV4X2RldikNCj4gPiA+ICsJCQkJZGV2
aWNlX2xpbmtfYWRkKGNvbnRyb2xsZXJfcHJpdi0+bXV0ZXhfZGV2LA0KPiA+ID4gKwkJCQkJCXBy
aXYtPm11dGV4X2RldiwNCj4gPiA+ICsJCQkJCQlETF9GTEFHX1BNX1JVTlRJTUUpOw0KPiA+ID4g
KwkJCWJyZWFrOw0KPiA+ID4gKwkJfQ0KPiA+ID4gKwl9DQo+ID4gPiArDQo+ID4gPiArCXJldHVy
biAwOw0KPiA+ID4gK30NCj4gPiA+ICsNCj4gPiANCg0K

