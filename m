Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9358D606A6A5
	for <linux-mediatek@archiver.kernel.org>; Tue, 22 Dec 2026 11:36:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RgfAXsDa;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=PXqXVMni
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:
	In-Reply-To:References:Message-Id:Content-Transfer-Encoding:Content-Type:
	Subject:Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=K+XDFZ7juIC0cfYVOoC8LhfJAoX0C5U7T3ROiTSu1O0=; b=RgfAXsDa8xefP2DG9kEiST6iRw
	YKwZvDR5Ope1V0gzpMeEQnsvH4EStA6LsXYVxTvo1NCDhSTB0ZAjS0MYNxIn1AdSWWctb6jcMs7P/
	Kdy1lj5Ans7/bjn8+F0P3styf+LIbToCO4X4tkPRqACiNMetR44MzEbw9YMTqiav9iU8zstTP9xlJ
	sGtrVbtGNuEXlDNuQ5h5GR0qBJQfdG9YwgQoLQXIn3qKiYGWm3nwLnEb7YXNMSzY4CX0ISfSwkh9B
	YSXfjnvY/AlABLmaL4YH2vk6jTLOqPd1cScgJ51KB49IWHo0uxoCZHgk4LTXX0vzQDys1dijNX8+t
	JmYUn7/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyAq-0000000AXzG-0zX5;
	Tue, 22 Dec 2026 11:36:56 +0000
Received: from mail-westeuropeazon11013003.outbound.protection.outlook.com ([52.101.72.3] helo=AM0PR02CU008.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfy9M-0000000AWHV-1dnl;
	Tue, 22 Dec 2026 11:35:29 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VOYAv9TN0UK4BKNnRJL9IhpfZxbIZUqZJU4Dw5AIZtbtd6Z5bAgICGp8lGVsBaARQ7MfRgZ+3I+td/m6WJhGHaYydeDBQr3sT3yR4EQXeo2ykVzDcyA9N1LUoeOyKULw8eyOw3wDnhXXh3NTKIVcvEflAJr/RjmG5KdFjLaSQdBNjsun12v6JXjLJoVFDggS288cK7AbyCzvfLE9dHHeiQAAORxMpGPuzvASmnCgwAysvg1T5hfqdWl7IF+04qVeUacgGA4h+CIaPOQiDG1a9Z4Wei+49vOWeUVDeyDTFBR5pFpzvznJFO7UEP4OVIag2fdUUwGwpfM3Bd3e2dyZ6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K+XDFZ7juIC0cfYVOoC8LhfJAoX0C5U7T3ROiTSu1O0=;
 b=OG90ksHzyy7cT+MxgM1Jzr1vemq4dRQZCLDh8ynuxddMLqMUwrcqR/NJMDjdqGe6PC9HxPUb2CEICH6FtJUrCCKz32BLYrkXYhugXxiccbLRazp+pmVSFnGgPv/nQeQtiYUO2AFzF1q0CjY6yQD/aLM0eUM17w8aYGbKvBiXK6Rqi7lgqAtQhnoSwQpvzTLqRRF5LRHBUWbHYfOsKIk9VSSeTdGxV6Juzz5jiteJl3SNibKaXAR1QDTW38uDXxkYLhf4z41afmoFQib3pGdFshsghySYEFOGtiYVD3e/Qc1iL/s8sTOZTiV9zI9AA+AScvV7OCRAia5NwyCJj8XZmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=K+XDFZ7juIC0cfYVOoC8LhfJAoX0C5U7T3ROiTSu1O0=;
 b=PXqXVMnioEBVqgVtmQPD8hE81if+P+YeAAh8yc6ON/WsIuOnS3lMBx8CEEVZb5g8/uzGh3YdswmHU1d+pORkEfeC2MVFBFpBYTbyodotq83Y41Z9A5jO9yIu1fhaPxzr/810w9e7L7y54E2IQHJJAri2o+W5IkVKf1Miqhi4UGerPk9zqN1pkWt6uZRXl+7gE4+JxBuVT6HC8/M2KvFgdbvt2JmZ50EnOGTH443Iqsl+B6mD64jUWXbHNMiTUwzJK/ooD9jOuCd8ug74s4fouQRvmZO8bKssNLYHJ1t/AWzRUBiTxvvXvIvjf6E4sE7slv836pJUG2Dl2hEMzVoJsA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by PA1PR04MB11529.eurprd04.prod.outlook.com with HTTP
 via P2P; Tue, 22 Dec 2026 11:35:19 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 11:35:19 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Tue, 22 Dec 2026 12:34:05 +0100
Subject: [PATCH v14 15/15] MAINTAINERS: Add NXP S32N7 UFS host controller
 entry
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-ufs-s32n7-v14-15-3de35659645a@oss.nxp.com>
References: <20261222-b4-ufs-s32n7-v14-0-3de35659645a@oss.nxp.com>
In-Reply-To: <20261222-b4-ufs-s32n7-v14-0-3de35659645a@oss.nxp.com>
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
 imx@lists.linux.dev, devicetree@vger.kernel.org, clizzi@redhat.com, 
 aruizrui@redhat.com, eballetb@redhat.com, echanude@redhat.com, 
 Larisa Grigore <larisa.grigore@oss.nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797939278; l=855;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=9DvbSxS6qES+Ineb0CSnKVCm0GaO9wfsIa+Oz87tk94=;
 b=ts1w+MdiEBfB9iX0QLO2TvxYtjtsfhFNk3hN3MDGmUIC0vNbq7Ct45wjOryi2xNXbE59+0BRS
 P7O58TzGr44AbSL6EzHtKF9NGKW6Gn+0xbBc/ZDLgSbuhSdCDocV7rA
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: AS4P251CA0010.EURP251.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d2::12) To GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|PA1PR04MB11529:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3f6f8603-f9e0-4930-b431-3a8d47fc0a0c
request-id: 00ebfcee-1b79-4993-ba74-08df601fa825
X-MS-Office365-Filtering-Correlation-Id: 00ebfcee-1b79-4993-ba74-08df601fa825
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|7416014|376014|1800799024|19092799006|366016|18002099003|22082099003|921020|10067099003|261026140227099003|261021121427099003|261102123227099003|261022105027099003|261009223027099003|261028144727099003|261026121527099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: tJ8blI8ttlaZBpo0Wc1wIlIngSacbwvlaTx/gfigkp8rgrwj4I6ZAk0iYUzpIcRx+Og3vaIMUa/BjBCceBPSQwNL4n82ay7HWdO18AC248Vn+UsQE/aIP7GKk6u8cTW8G6kk9+iYA7+WJoUx4E+Fj8keDps426LjMFcu/biv2RZfj3RrFy4O64gDy6FzsRTuDoyhWG93/atqdsfMu31D0RY5eOhAtVNkntlZV6hYJE2NI/a99JG1JPHuQo3JohEqgYC54JdEN/x1HC3ruTDh+Pont9Xua8GRdZWko0p03OP7SqaA5Q3lyyN6wxkZz3o2Jd6DRIqBNEGfCIW6PXQFMyeTo+zCDNvDhH1F+KAWkhZkN0JPuyx67nEBVEOYEUFXM3xoIGAMLEs5XJLxWeqPlgDXlmT13VqToVmmBOQG1sjYzXwPkzlpGIUCp1jrkb8MT6KZ7YkxboShp+JGa85gPwski/5EATdUOTuBp4mgfrXJFiNw/Gr/8OdgGVCg2R9HYZucKAcMbPMGYGns3DUIRWDYEmvkapjolTDXVIybshkxzs2McapCBSnrbsMgfBMrwyDouzgj7HrJ7O4qk+VmuDcWYcMm37vQtUbcvxfbmb0CXibQVwxk4SSXkrPBCmdbcqxU6Od7qwDwNLyzpxckkqWI6GocmPd0pdHvc6t3ck+H/QF6tzQ0ZKJxboCLimotyYeBrANi0/EkT8rOQqNXjg==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(1800799024)(19092799006)(366016)(18002099003)(22082099003)(921020)(10067099003)(261026140227099003)(261021121427099003)(261102123227099003)(261022105027099003)(261009223027099003)(261028144727099003)(261026121527099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N1BnV3RpOUV2clhEdlYxWFVhbnZoeFU1WENqek9jNk9LRldSalluTVdYZE5L?=
 =?utf-8?B?eldzMkwvZ1hWL05pYW8vRnd4RkpaNENJQjAzMExuUk1uRjdJV0krdFM2enZj?=
 =?utf-8?B?dnpjbDRCOHJnUElVVStRWVBXaWFiNU0zQmYyVUZmM1ZFZ2hNMTd6dmNhTjVi?=
 =?utf-8?B?R1pwbFJucFRWWTkrQU92d1ZCQXZpT3lvNm5ieXhkK1JUSGtXNEd3MDJMYzg0?=
 =?utf-8?B?RmpjQi9GdGx2MnJCdkd1bVJ5NFpwVldpbGNhQnViVWpCZHQwOUdydjlYZnUx?=
 =?utf-8?B?RDRtYVR5SUkvU0NRRW1vNUJvRTJJYnF5NnBHekordzZ1Rjd4OXd6WWxHdUwr?=
 =?utf-8?B?M0xkcHJQVUJJRnBOSWdJUTlxY0MzYzBqM1ltYjJVK25sZ3ZqeXY5cDJLTm9O?=
 =?utf-8?B?d2ZEY0RSS2JBRTA3WG1maXRQanFvQmQ1eWlhOTRjM0RUS01ZeFlNTnBrZkU4?=
 =?utf-8?B?RGt0ZTN0YktyQU5sdUhvYUpUdXFJVDg0S0tqSXoxVFFuY3g2Uzg2YXZQN2xD?=
 =?utf-8?B?U240UU40OE9IS3l3RTdETkFZeTdIZGhjNWRDRGVadUg5eGUwd01XYlZ0UmZ3?=
 =?utf-8?B?YUsxK1JnRnd6UmFRbzFjMFpmNVhBYkFEOVp0NmU4RU14UlpCQ0J6TjZYaUow?=
 =?utf-8?B?VHl5cHFIUWhVOE5TWlZiSDJuSGc2N3NiZUp3blhPaHpOZ2k0OVNmOGlSOTQz?=
 =?utf-8?B?TTRUUEp1bWt4Y1lpN2FVWWVjOVhGeHBweFlmaUc5RUlGVHZSSDFmS2sxWnhh?=
 =?utf-8?B?Q3NsR0xCYURUOU91SDRnckxPVitSMXZ1cHdRQTdWYnpPdjFRRi9BUWNmaDRX?=
 =?utf-8?B?d29YejJ5czRhWWpYUU9pd0VvUS9ORTNpaDVSeUdvN0FXT1Jpd0FsS0FNZ1VB?=
 =?utf-8?B?VjJyeCtDVGxha0VxMlBQakV2SmJsS1FIclpCVFY4bU9BQnN2K0I3bFJKZXI4?=
 =?utf-8?B?T2d3ek90bnljYzJ0Vk81eEZ6Z0VmNTViV0pjZzhwems5d29TZTlZNGU5aUFN?=
 =?utf-8?B?THJGSmU5T3JmZFZXUFJwSUovUFJkMkk1YnpaSSs0OU1lWVZaeEVlTmtRZmZV?=
 =?utf-8?B?M1dvbk5BUm85RXlKRHVvczZmOEFNbklyc211MnR0SWRRYUMyTm5NdlBzMzJN?=
 =?utf-8?B?Z28walIySTQzRU9WNUw0LzN1cGkxWVFFbHdldytWWGpyWjBPSnlzTkZ2d29z?=
 =?utf-8?B?QnV4ZnpqdU9MVG0wTmxSNHArTSt0UlJyT2FKTFBnUDNCY1FaNDIyZUJGTDE1?=
 =?utf-8?B?NWdGSVlnTEZ5V3EraFBRUDhrbklNVlc5Q1h3UHZsc1RLNHgzbnM5dEFPbXlP?=
 =?utf-8?B?MEFNN0l2REtFaTdXMVk0QUkzRjlSRERUZURnR2NIMW16MHNmVk5FVU9Rc1hy?=
 =?utf-8?B?Q1dTMllJOURnVEJ5TDYraE4yUDZxaUp2UHVKMkNrOGdnT29Xc09XSmtIckpp?=
 =?utf-8?B?ckw1TjY4V0dnV1V6Ly9BQUJpOGhkVXJubFg1V2RPQzhOQ29vTTU1ajJtcjFo?=
 =?utf-8?B?QTZpcEVmMlpRTU4ybzRQYmhrN2UvUU1LbGxmOXFTa3ovaHUrQmh1NDcrUzhY?=
 =?utf-8?B?ZW0vaWZTZHVnK1V1TEFSdjgyNkxCK1kvdU9xaDZTYmY2eGNrekUzWnRmLzJr?=
 =?utf-8?B?QXN3cFY4VDU3b0FldDk1SmJBQ2dQMmZjZDFXOXFuVVR2djZhd2s3RXFkWEpa?=
 =?utf-8?B?STM5ZG9YTlkyc3lqbitVZm56eHdMcDBLS0Z4bm01Nmc2YU1sRU5VaS95Y2pI?=
 =?utf-8?B?SEk1eXpiT3BqZi80T0JOUEpjcDdkL2phUXBZVE5nK2EvNURrV0lmR2lMTFFR?=
 =?utf-8?B?a09CdmFoZ0M2UXp1Rk9qZjBkVHFIM2pPbWV6Q0U2cmRpeDN5WHVVaGM4a2w0?=
 =?utf-8?B?WGErdk8xQWhKSU9NNkhXcGtiOWlxa3d4R2hTOUVjb1hnV0Y2UVdDY0lnaWtJ?=
 =?utf-8?B?NEhJczIreWhGU2I5ekpUY1d3aWoxS0IwUXVtWjQzaUJvbHlnUnYzLzZFVXpK?=
 =?utf-8?B?SUFPSHlBcmpSYWQ2SFRndWdFb2ZuREZwMlV0WTc4NkVFNE5jbVpsMlhMeGRC?=
 =?utf-8?B?MGhJckpLcmxtc0FNdlc1dWhVOVpySkx0dllkQVlBQ3V1bVpGdS9xd3lwb2Rq?=
 =?utf-8?B?ekhUREROTzVxZXF0dHNaLy9ERngvRUxOa2l1c0kxMGdaZVZHVEh2bmNvbG1j?=
 =?utf-8?B?NVp0dDBjUkRpTVRTVndDb2FtOFhRNktHaEZkUUYxYzN6eEVJNmd0aWlDYllU?=
 =?utf-8?B?K3F1SmJXdTljZDY1aDVTbDdvTXMxcjROaFdHb3ViM3htSlZ1akVyYlhNRUMy?=
 =?utf-8?B?dlM1SVRFT00zQUFKSlRDY0hncVVYbmllYmpoNUkyM3lHVDlEa2NYUT09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 00ebfcee-1b79-4993-ba74-08df601fa825
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:35:19.2029
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IHDQUj0rVIc78tZVAaR6/db/yec3NFFPa+1A42dxFzKLltTQPSvYhyRTWACBGXcj+O0GhPjYtaNRpPjuKBfraA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB11529
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_033524_484027_BC4E2422 
X-CRM114-Status: UNSURE (   7.55  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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

Add maintainer for S32N7 UFS host controller driver.

Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 1656342c3780..2f20ad64f9f2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -29020,6 +29020,15 @@ L:	linux-scsi@vger.kernel.org
 S:	Maintained
 F:	drivers/ufs/host/ufs-renesas.c
 
+UNIVERSAL FLASH STORAGE HOST CONTROLLER DRIVER S32N7 HOOKS
+M:	Larisa Grigore <larisa.grigore@oss.nxp.com>
+R:	NXP S32 Linux Team <s32@nxp.com>
+L:	imx@lists.linux.dev
+L:	linux-scsi@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/ufs/nxp,s32n79-ufshc.yaml
+F:	drivers/ufs/host/ufs-nxp-s32n7.c
+
 UNIWILL LAPTOP DRIVER
 M:	Armin Wolf <W_Armin@gmx.de>
 L:	platform-driver-x86@vger.kernel.org

-- 
2.43.0


