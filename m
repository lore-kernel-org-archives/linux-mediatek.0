Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F5360A260B
	for <linux-mediatek@archiver.kernel.org>; Fri,  4 Dec 2026 08:37:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H294qonY;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=CeBg7kEs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:
	In-Reply-To:References:Message-Id:Content-Transfer-Encoding:Content-Type:
	Subject:Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WpI6uMCc3UvYE/eDNEZenLD+oOiV0E8HgAPPenUdOqs=; b=H294qonYDi1XPuHKE9SH5aMuZR
	qE1qtM6/5ywOcdaVXfRwKnQD2A3av1MmXQO4Z6OCZmnPbeIa59b1YJJ4qm5Z6DMrBtTFdVpJn0EBz
	9dPCIMcbAc2IzmvmRjrrlskslkpeGD2gFnGq52wAwIPzb+3AzYEjaoVC47RSbbBizVnNl9HfriUmx
	RJdgsm2xlLU/EcEW9X1IJSNZut+eQjC+prIyrGLCnVEaE1NdCU+bw7mFCiuyjovQFWmAuJz2BRAj5
	4jOeFrhTR2XV2/g1Q+puhZfic8rGvQIaPBJ4ZnXcaD0csv+JL+bS/YyDEnCJfAlybg1zO5aKDkRpU
	ncOAa7Mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOnh-0000000HBP8-1bJk;
	Fri, 04 Dec 2026 08:37:56 +0000
Received: from mail-westeuropeazlp170130006.outbound.protection.outlook.com ([2a01:111:f403:c201::6] helo=AM0PR02CU008.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOm6-0000000H9vs-0psC;
	Fri, 04 Dec 2026 08:36:17 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JSaVI/O5sxkf0BRyzfpS8jUMYBWBM403y9J7p0Ca7Wxm3XtxSLtCZ00jqBcWp1yqtuGaIBweysgC+jJQime9mhevr1O5YwEQqXGS5yfJ3xui0ZUffQm3aNPHTruCsUTjfMR/w6RT3KP75Df6BVVhuArhwGNM7UMO5OKjFTLi7VTWRrshQUKsRp4nFiH0Vyv8tiN6g3P546TmxCaXXmfnekXICvReOUO9P3cJOunLg1KpUHGjr89eaMBocHci+7uBjCpUBqMB4Lyzl3k5OXabZ+FIZEQxt4ptrLxCIYhELih5Hlj2CGA3owLiU+Q4uhxguQe9BlIIzJDlkfXUjx64cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WpI6uMCc3UvYE/eDNEZenLD+oOiV0E8HgAPPenUdOqs=;
 b=COkqgjDjfu5uQdvfHFWC2mKUfGHteVqL2bDbj6+oTaguPO72X+EuoNNPw4F+tIwi/jVIwQ2rHz0yx/5T3Wx5yNWpJhSHDkIzN7iYtRWF4QJqerLpaa6lUPW8mvYkUXYNCynxl+tGRbcrBRmR4O3pVudTF46vrP3hsqbq+Vf9UTiwKwg9hZL4bSTmXyK3P4CuxUU/7t5m9Xi08Bwbr6yRX4JP6TsCC5TNocgAIZYOFgBQ0vJknHipAlIiP4CDSiIsKhj+2JPOEgP19QWJDo+SA3+d9MoPk3BnKE+9Qc1nA1/6ZP9iyHsUsuFlAetnUx3iJVK8tpfpdA795j+/smJd7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WpI6uMCc3UvYE/eDNEZenLD+oOiV0E8HgAPPenUdOqs=;
 b=CeBg7kEsPwH0gZ9tQIqXmXRO8b4K+BscXly9Fuxg6d/PG56exgNn3D3FqKovLjoIce0cLpTVmp3SuNwHlYZhBDRjaIB0EyJ1b8Xzj2Tg/K2MLTRhJXt6JNP4X7hJBkzbd/lQjJ7q9nUBglZUJRvnB5fAzQLvT5PQ6brNLyPDC7Ln5EFA6MrWxZk0bnQ8G2s53BahemvcdQbHCmXbPmCSJxM/i20Nlq2YDadXhXZ43v/UhwF5BmCveAx9roV+FcWt5H4q555lYRsv4mjR3rkKzZLrfRh/NocM++aPreRff/YZWT9jKKDFObM/mCZoVNshLEtYQBFJ6giwl0MLrifPfA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by AS8PR04MB7558.eurprd04.prod.outlook.com with HTTP
 via P2P; Fri, 4 Dec 2026 08:36:04 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%5]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 08:36:04 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Fri, 04 Dec 2026 09:35:20 +0100
Subject: [PATCH v12 11/14] ufs: pltfrm: Add a flag to manage fixed rate
 clocks
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-b4-ufs-s32n7-v12-11-4cf32fc871a0@oss.nxp.com>
References: <20261204-b4-ufs-s32n7-v12-0-4cf32fc871a0@oss.nxp.com>
In-Reply-To: <20261204-b4-ufs-s32n7-v12-0-4cf32fc871a0@oss.nxp.com>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 Asutosh Das <quic_asutoshd@quicinc.com>, Can Guo <quic_cang@quicinc.com>, 
 Pedro Sousa <pedrom.sousa@synopsys.com>, 
 Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>, 
 Ajay Neeli <ajay.neeli@amd.com>, Manivannan Sadhasivam <mani@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Peter Wang <peter.wang@mediatek.com>, 
 Chaotian Jing <chaotian.jing@mediatek.com>, 
 Stanley Jhu <chu.stanley@gmail.com>, 
 Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
 Heiko Stuebner <heiko@sntech.de>, Orson Zhai <orsonzhai@gmail.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Chunyan Zhang <zhang.lyra@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 NXP S32 Linux Team <s32@nxp.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-renesas-soc@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 imx@lists.linux.dev, devicetree@vger.kernel.org, 
 Larisa Grigore <larisa.grigore@oss.nxp.com>, eballetb@redhat.com, 
 aruizrui@redhat.com, echanude@redhat.com, clizzi@redhat.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796373342; l=5794;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=gfpDkcJvEuz9ohkYzalTe5JXhCA/VTTkJXlX970pQDU=;
 b=Y24dl329MXuTiyuFWyy3uKZZcmgwDktL9cl+RjuAqGcQrwgJkiGW4XJksNzBXOSOKQo5FCDum
 iDzVl9ZjjseAbMI+aPGw085SReuqzpSct76NCFlkXbATUFS948qnBJw
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: FR4P281CA0063.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ce::10) To GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|AS8PR04MB7558:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4030ac91-c727-4ff6-b0c3-4c59c47333bb
request-id: e584027f-3ecb-48a7-0ef2-08df51e1a283
X-MS-Office365-Filtering-Correlation-Id: e584027f-3ecb-48a7-0ef2-08df51e1a283
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|19092799006|7416014|921020|10067099003|56012099006|261028144727099003|261022075727099003|261102123227099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|18002099003|22082099003|5023799004|11063799006|261009223027099003;
X-Microsoft-Antispam-Message-Info: 4dhCbSKKNNoxD6RK7uSAbaq66aI8dCNnwmsS7Orjv++zNCDX4UkEjx/BRcJXp+7UAhrWG0pofnHzYAeOAmk+wCIS2L7CY6Y57dFXbse68wzWUCnkZSdfxFFIb71rCgUZvKKXI7ERLYoQUCvpy6JC0KqaEjJ5WGoxNxKh+4THaf9rUc065PcQthlWfW9TgcMImocWjtImemhfV1jZ9bChxTwzKSA+C/eta3jcX6jUiGDQ18CCUpCXSEbAGje8Qf1+uSnraL+KXzx0svtFW3WC4bymyrP+wc0N1gsOVS/i520XHQts84D9K8MrlylD/xUH6+K0uyl12XD6TnemQ9cEvgmcL5zEmtycT2VP19a8XLwvNFzlE3wEZMDpWBkcAkCYhsL6WOVPKh8ruQbm2KfRPh973EClWEVbSqz5TC2/YQzb/WkbFsNhNPQOK+NY4J6vQjTHPvIaszIChxSN4MQKW3LFUIgMt+yAkW7ICYEsyyZIPir2GKcODTWgqzUg0WZfU+Bx5Up2XQs/dW4zbYqmwDr0NU5wQRougJqmRAIyEHnYfch1ohhoTP9lXV5DlBY/lVlnh5ThUZxE6V9LUf68HTz0SJeyNt74SsSwhfxguhUXKKpeSiJ/KURXA2jJxx2iQdDPoyXNvfi8mmHeSElCgds1EPp2kU4h/v+jcvuJrztEBhF4EUzJXk/8/4vlvzqwpIe995TqiLI5E6LCBFqtFA==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(19092799006)(7416014)(921020)(10067099003)(56012099006)(261028144727099003)(261022075727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(18002099003)(22082099003)(5023799004)(11063799006)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?clpGR0pjTFVBb0V2UFpZL1N2N2s3RnNSSldCKzg1YmsxMG4zK3FCN0hJUlRj?=
 =?utf-8?B?RVowdjBaMmp4VVl3dG13UkI1YW4rSGJGYkhZa0tMdG55Mndid1NBcU55RWdU?=
 =?utf-8?B?TVBLME5yOG1kbmR2V1g5MEovaGZibzFUd0JWZ2dpVVp3d1Njc1pPM2VJV0Mw?=
 =?utf-8?B?VlBzWVlVVVdYbkM5bXFrekdmYkt3SFpla3MxNE5JSTMxNlRWS3U4OEZOWGlG?=
 =?utf-8?B?WEl3a0dKdWxpRzk1YlBlWUxldnJQR25jODBMdDgybGY0cmpsaVNuYU9CUFpM?=
 =?utf-8?B?bzMveUtlZ3BaNnVjTmVKNURleGZxMURVdFZndzVZbmhYbGN2Vk93L040azhD?=
 =?utf-8?B?YnRpK3VTRHZtUFd6SklVV0ZoOGp3VVllVHp3VXlqWEFhUTJ4OXNvd3J6V25F?=
 =?utf-8?B?Z01kWFA3M3ArS3BzSFlBdDIwZm16WndtdUZyaEVINEx4ZFNLbk5yMmJBbzZG?=
 =?utf-8?B?ZzlBZUpKTXA5WGNGeHVZMGhSc2FYSUFZY29aUnBhYlVpeHlxcklNYVVOTGxZ?=
 =?utf-8?B?K1l1b3JmeUZCWEllTTNSa2pVWHJBb3F0VXZvS0Y4Z2dTeCsrZU85WlJMV3BV?=
 =?utf-8?B?bGlqVTZoQVVnNEdJR2Z1U2tiY0Y4bHk2c2JGai9aT2ZuZmZ2VUhEakJjcW1K?=
 =?utf-8?B?R1pzYnFYWjI2SkJQUFczV0RCMTVVSmR1Q1RORWhBUTl4ajlOQ2MxcUI0TS8x?=
 =?utf-8?B?UGloaGJ1WDNYQjBHYng0dnVvWTQ3RitlV3Y1MHYwbDVlalJFNTZlM09ySGhX?=
 =?utf-8?B?Y3UxWmI1UFMrYXVIZ2xNM0lscGdmNlozZTVaelE5Y2pJb1dFdGkvOTU4cnln?=
 =?utf-8?B?V1JDendib0xpVGNpQldqWHc5YVdaSExoUm12RU9NSURoNDZTdnRlM2FLd1lS?=
 =?utf-8?B?TEFHVklYTWI1MHI3MzFWZEIrcTYya1FmQWJad01Xb0hpZStwakVKMGh0Y0hS?=
 =?utf-8?B?MHEwMUFLNzRzTHVtSHFVY2toeEpTZFowTlhoVDFRdC9WN1g0UmZUak13ZTgx?=
 =?utf-8?B?UXVUTXRqT0pyQk9nTm5pKzE1OU5zOXlSOEt5WGJjV2VuR0RnOWlPNkZZQmZP?=
 =?utf-8?B?amZwS0F6QXg1RzBESGF1TDFTbEZWQnhGdXhZVEN4ZnJsR1gweUtQQ3pWVUZQ?=
 =?utf-8?B?SHNjNVZXWkdRamQyNFExQnNKaTNFMWdYRGltWnlvYndBK3kzYjE1bmlrY21F?=
 =?utf-8?B?SlJtYWYwTzlLZm9mT0Rpcm1vb2xrZ1ZzMWFIYzZLUXg3TTllZE1mZERNaCtC?=
 =?utf-8?B?ZEpCMDdrNXd3QkkvaEc4NEFXbFM0STVpUjBnNldjU2U3aUdrVWp4RS9QWlI0?=
 =?utf-8?B?ZzkvakRuNGpmajMxWnM2RjRzdE43NHh2VHM5VGhWQ1ZrbWo2NEJCRmoxODBo?=
 =?utf-8?B?ZkxHdFpVdzBndlhjUnkyMEsvNmNaWVlVVnhxZU5wajdHRUU2dVVRWk54SFN0?=
 =?utf-8?B?dmpiRVEvd0VveVdERnFoUUFrbVBNREg3RXRwQmZDcWhtQ0dCQTIvcjc4ejE1?=
 =?utf-8?B?RkZIckNjb3NnaDVaWWliTnNlNWluUGwvalNzRGlMVkRySW5TcmhTb1A0SUs2?=
 =?utf-8?B?R2k4VzlZVDgyRU5Da1RxM2ZvMFAwckFrUGx1b2tObHBEVk1OUVl4ZENvdU5Z?=
 =?utf-8?B?ajd4ano1c3Y1R2puUENCazlhL1YxeW9NNVhzeEVFTDVHQmkvbmhTb2FsaExv?=
 =?utf-8?B?UjdQZDhyMkoyR293aTJwaEZ1ckJWVElDWkcxTm45b3V1WjByT21NbHJZQ2VO?=
 =?utf-8?B?c3FmL1VjRFFyREIwbUxteEZPNStLbnIzak1ocVBWQWsvcVRUWXhnVFlPZ2VC?=
 =?utf-8?B?Q2RtdUZhU2NEc205NXlDUVVzZ2FoVXlUZlpHcXlwOTl3Ujh2VUJnL1huYmpV?=
 =?utf-8?B?VnpEdHRLeHdhZkZ0d01pamtvam5zR3ZJL2FHd1YrQ2xhSHhaOXAxTzNWL1ht?=
 =?utf-8?B?NHpuUTQ2VW9Vd3JLcldkWVhaODVyOFdPd25FYkJHd1ZVVDExVTFkSnVTQVdp?=
 =?utf-8?B?OC9ldzZYNnJoakM1YjlIVmE1WnZuVUp2Qm9Rd21HUFowTXhkTUY4c1I5SWY1?=
 =?utf-8?B?WHIweDIrSXpvSHAxY3BYeFdSekRFZjN3dWxyU0JBTjd3TlhueGN6V0ltYnVT?=
 =?utf-8?B?cEhQbHVBWFBRSWM1TVFoMjBENkR2RHkwMzlydnNmVkluZ1Y3SEswTGRPN2JH?=
 =?utf-8?B?aUxwdERqVHh3NDR2ODVid2Z0Mm9UU0xIQjNnYnBUY3J5TVBJTytLbXRXeFd1?=
 =?utf-8?B?dnlFQUozQXM4YVVkamZPc1d4QkxpU2o3M0NKQTlMOUVGbUV1YnU1Y294T05G?=
 =?utf-8?B?dFIwdkxLWU9zc0l2cXpXOEdFTTBuaFdBbHlBQzdJcHlDeTFGUXdicENXVnht?=
 =?utf-8?Q?6azy2HBNxUaeyi98=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e584027f-3ecb-48a7-0ef2-08df51e1a283
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:36:04.6824
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0FCo7WcB/qss18V53kb/8VryW7Gb/Cf+muDnovSFckxd7gitNKIeYT2hlWQU0pLH2IDQ/jbRVIRBrglL7HkB+A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB7558
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_003614_490179_A2D65055 
X-CRM114-Status: GOOD (  20.16  )
X-Spam-Score: 0.0 (/)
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some UFS host controllers have clocks whose rate is set by the clock
provider and is never scaled. ufshcd_parse_clock_info() registers the
clocks listed in clock-names only when freq-table-hz is present, and
ufshcd_parse_operating_points() only when operating-points-v2 is
present. On such platforms the UFS core therefore neither enables the
clocks at probe nor gates them on idle and on suspend.

Describing these clocks with a dummy operating-points-v2 table, or with
the deprecated freq-table-hz property, only to make the core manage
them is not desirable.

Registering the clocks unconditionally is not possible either: some
glue drivers list clocks without a frequency table and manage them
themselves (e.g. ufs-rockchip on rk3576), and the core would then start
to enable, gate and possibly scale the same clocks.

Add UFSHCD_PLTFRM_FIXED_RATE_CLKS. When a glue driver passes it to
ufshcd_pltfrm_init() and neither freq-table-hz nor operating-points-v2
is present, register the clocks from clock-names with min_freq and
max_freq set to 0. ufshcd_init_clocks() then leaves their rate
unchanged, and the UFS core enables and gates them like any other
clock. The flag is not meant to be combined with
UFSHCD_CAP_CLK_SCALING.

Assisted-by: LLM
Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
---
 drivers/ufs/host/ufshcd-pltfrm.c | 57 ++++++++++++++++++++++++----------------
 drivers/ufs/host/ufshcd-pltfrm.h |  9 +++++++
 2 files changed, 44 insertions(+), 22 deletions(-)

diff --git a/drivers/ufs/host/ufshcd-pltfrm.c b/drivers/ufs/host/ufshcd-pltfrm.c
index f8b2d64b6b4b..50afc2816dc7 100644
--- a/drivers/ufs/host/ufshcd-pltfrm.c
+++ b/drivers/ufs/host/ufshcd-pltfrm.c
@@ -21,7 +21,7 @@
 
 #define UFSHCD_DEFAULT_LANES_PER_DIRECTION		2
 
-static int ufshcd_parse_clock_info(struct ufs_hba *hba)
+static int ufshcd_parse_clock_info(struct ufs_hba *hba, unsigned int flags)
 {
 	int ret = 0;
 	int cnt;
@@ -51,32 +51,43 @@ static int ufshcd_parse_clock_info(struct ufs_hba *hba)
 
 	sz = of_property_count_u32_elems(np, "freq-table-hz");
 	if (sz <= 0) {
-		dev_info(dev, "freq-table-hz property not specified\n");
-		goto out;
-	}
+		/*
+		 * Without a frequency table the clocks are either registered by
+		 * ufshcd_parse_operating_points() or managed by the glue driver,
+		 * unless the glue driver asked for fixed rate clocks.
+		 */
+		if (!(flags & UFSHCD_PLTFRM_FIXED_RATE_CLKS) ||
+		    of_property_present(np, "operating-points-v2")) {
+			dev_info(dev, "freq-table-hz property not specified\n");
+			goto out;
+		}
 
-	if (sz != 2 * cnt) {
+		dev_dbg(dev, "no frequency table, using fixed rate clocks\n");
+		sz = 0;
+	} else if (sz != 2 * cnt) {
 		dev_err(dev, "%s len mismatch\n", "freq-table-hz");
 		ret = -EINVAL;
 		goto out;
 	}
 
-	clkfreq = devm_kzalloc_objs(dev, *clkfreq, sz);
-	if (!clkfreq) {
-		ret = -ENOMEM;
-		goto out;
-	}
+	if (sz) {
+		clkfreq = devm_kzalloc_objs(dev, *clkfreq, sz);
+		if (!clkfreq) {
+			ret = -ENOMEM;
+			goto out;
+		}
 
-	ret = of_property_read_u32_array(np, "freq-table-hz",
-			clkfreq, sz);
-	if (ret && (ret != -EINVAL)) {
-		dev_err(dev, "%s: error reading array %d\n",
+		ret = of_property_read_u32_array(np, "freq-table-hz",
+						 clkfreq, sz);
+		if (ret && (ret != -EINVAL)) {
+			dev_err(dev, "%s: error reading array %d\n",
 				"freq-table-hz", ret);
-		return ret;
+			return ret;
+		}
 	}
 
-	for (i = 0; i < sz; i += 2) {
-		ret = of_property_read_string_index(np,	"clock-names", i/2,
+	for (i = 0; i < cnt; i++) {
+		ret = of_property_read_string_index(np,	"clock-names", i,
 						    &name);
 		if (ret)
 			goto out;
@@ -87,8 +98,10 @@ static int ufshcd_parse_clock_info(struct ufs_hba *hba)
 			goto out;
 		}
 
-		clki->min_freq = clkfreq[i];
-		clki->max_freq = clkfreq[i+1];
+		if (clkfreq) {
+			clki->min_freq = clkfreq[2 * i];
+			clki->max_freq = clkfreq[2 * i + 1];
+		}
 		clki->name = devm_kstrdup(dev, name, GFP_KERNEL);
 		if (!clki->name) {
 			ret = -ENOMEM;
@@ -97,8 +110,8 @@ static int ufshcd_parse_clock_info(struct ufs_hba *hba)
 
 		if (!strcmp(name, "ref_clk"))
 			clki->keep_link_active = true;
-		dev_dbg(dev, "%s: min %u max %u name %s\n", "freq-table-hz",
-				clki->min_freq, clki->max_freq, clki->name);
+		dev_dbg(dev, "%s: min %u max %u name %s\n", __func__,
+			clki->min_freq, clki->max_freq, clki->name);
 		list_add_tail(&clki->list, &hba->clk_list_head);
 	}
 out:
@@ -670,7 +683,7 @@ int ufshcd_pltfrm_init(struct platform_device *pdev,
 
 	hba->vops = vops;
 
-	err = ufshcd_parse_clock_info(hba);
+	err = ufshcd_parse_clock_info(hba, flags);
 	if (err) {
 		dev_err(dev, "%s: clock parse failed %d\n",
 				__func__, err);
diff --git a/drivers/ufs/host/ufshcd-pltfrm.h b/drivers/ufs/host/ufshcd-pltfrm.h
index 0dc48c8d89d5..1f612734507c 100644
--- a/drivers/ufs/host/ufshcd-pltfrm.h
+++ b/drivers/ufs/host/ufshcd-pltfrm.h
@@ -5,6 +5,7 @@
 #ifndef UFSHCD_PLTFRM_H_
 #define UFSHCD_PLTFRM_H_
 
+#include <linux/bits.h>
 #include <ufs/ufshcd.h>
 
 #define UFS_PWM_MODE 1
@@ -25,6 +26,14 @@ struct ufs_host_params {
 	u32 desired_working_mode;
 };
 
+/*
+ * Register the clocks listed in clock-names even when neither freq-table-hz
+ * nor operating-points-v2 is present. Their rate is set by the clock provider
+ * and is not scaled, but the UFS core enables and gates them. Not meant to be
+ * combined with UFSHCD_CAP_CLK_SCALING, as there is nothing to scale.
+ */
+#define UFSHCD_PLTFRM_FIXED_RATE_CLKS	BIT(0)
+
 int ufshcd_negotiate_pwr_params(const struct ufs_host_params *host_params,
 				const struct ufs_pa_layer_attr *dev_max,
 				struct ufs_pa_layer_attr *agreed_pwr);

-- 
2.43.0


