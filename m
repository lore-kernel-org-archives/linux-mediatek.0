Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90BD1606A6B9
	for <linux-mediatek@archiver.kernel.org>; Tue, 22 Dec 2026 11:35:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LJlBewXP;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=AHv2EStg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:
	In-Reply-To:References:Message-Id:Content-Transfer-Encoding:Content-Type:
	Subject:Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FUYu+5OBHru4XYw2dL6it4VIfX4fnhDIksOzRIYq580=; b=LJlBewXPH40L4gcv53MCE5OP+3
	Lh57fI4ZuKuZhRhGtHfM0LY/UbzT/JxECHUYTVoIxAzTfJGryNaIzEnGH1GOwJ9XUh3y/txf6G6BG
	t3jyOkMeyR/t2+xB7AdLERAfglseTLwpFO5ggo1WbJwU+17pFHLfJxaKWQ2IMWxpDwV7ZWsmFsbIQ
	t2q3dBfqn4d9OFTaOHKNiycK8PJDw/6PNCbkKK93DqIx1BAjj4ilzAo5U3ZLu3ipnQCbNBnl968l1
	Pd6MwMUz7nIf25ZfYnGAIDAxBbSozT+3TixZdyKez/qBP/WM0HAEhmCWoLFgydCEibbMJgBgw7+cP
	nNuVbTnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfy9K-0000000AWGd-0LwI;
	Tue, 22 Dec 2026 11:35:22 +0000
Received: from mail-westeuropeazlp170130006.outbound.protection.outlook.com ([2a01:111:f403:c201::6] helo=AM0PR02CU008.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfy8z-0000000AVmP-3MSp;
	Tue, 22 Dec 2026 11:35:03 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=chYjHY8d4oQwIaqNN+S6lYnljxCXItgctVwhc1bQ/fPkkfAbPx2FUgLcVIGu/AHZdDukdDMPSa30JVQrZM8KSY/sBQF5rT1iZVbcLoaLMN5f+KLm3A9Z38VJcGlY6osqtN5FZXq9yqcTmLPXDgBoIIPksMVfB6bhn4qretxXh9WljD659vJh9E0QP6mFF63vuD553cWjVGSyt7j9CX0/XSREZFZFbxf/Fk0/dB1bfpGrNTFJ/KnpA04d25tlaprbIQocJa1uzGetjY5YwJCNbZO46nN9aRh4wXdZtaqQfSvhVm+tekr0xKu/wuQMaE1ajZcnxmBkoVZoPNdzMh40+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FUYu+5OBHru4XYw2dL6it4VIfX4fnhDIksOzRIYq580=;
 b=DtNxGlL8cfAIR9BmMskjLINLUMpSMjlAuBMYz+c/Nx31o+IO8YHY/M76ETwpWdgUXeCrblSjWCr4Mes34/ovyQVwk3Ye3oqHWppV//BnXSPDxLcfc5YTH2tQbPBjeORJT+S6D117a5+gpX0/3A9YNL0VCO5bXDq+slhkVUuTPF5WnR9BHLToMSmSu9jyHmpzA+qjzGjKT7kryv+dfgsvYc/DhXaLB0pmwVdKsBWoEtuSDmeDwAegDkeaGULCvQEAwlNso7vjPB/jqexIMsVIJIIu4wZlDbSK5mIFT2uYzLMzyWrrCjTh06o4rcq/WlcAUFBwvFwnB+HB4ML//yMu7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FUYu+5OBHru4XYw2dL6it4VIfX4fnhDIksOzRIYq580=;
 b=AHv2EStgO8WYJ6Tnqmu/p/sXPiXHppK/NsksfFG0iTLVR+hLBdDZ3WC4gWb6WL6CgXCRI9e1beh3APi328tyMML4EEzxDJj1o1NJ5RAL2Q/LicUht4ntHOYcvmfh/Otm7NnyCglcm+afMPLZTLxFAsbdGy+zqJdSQe0fEwPxy+g6ivOS0+gMJKjfTAdP6xg0U6yVMctm43ff6ABKzVwXsxnkdQwSaJy+8wxsRVxhsEkkeYsjgCK6RBvDsajdbg2KQHvzHfb8+eg/mVB9HW4UcWwu6yugDQ25vsJeQLMNparzXLulLF4t54bP7+FDXE9qWdgXkWMloLrwJXBvc11r8Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by PA1PR04MB11529.eurprd04.prod.outlook.com with HTTP
 via P2P; Tue, 22 Dec 2026 11:34:50 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 11:34:50 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Tue, 22 Dec 2026 12:33:52 +0100
Subject: [PATCH v14 02/15] ufs: dwc: Return a negative error if the link is
 down
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-ufs-s32n7-v14-2-3de35659645a@oss.nxp.com>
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
 Larisa Grigore <larisa.grigore@oss.nxp.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797939275; l=1781;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=KgJpsPdL/jxRaUvnFkrRinHoFAYKFpHZXbwYz3D5Ajg=;
 b=mRkZXbSnHID/8jU+JOVj0KmwCSAKagI5HeaxYWsjGMEoDJkI77Bf440fmVYU7OlWxMATcIF0Y
 E1hpwxaM4HYDvbQviQHyylLVb/NEj4w+UDBAd8AWw5qXhAm5HcDesIw
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: AS4P190CA0040.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d1::20) To GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|PA1PR04MB11529:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9e65f643-93a0-409f-85e2-91f815a2709d
request-id: 92e6e09b-13b9-44d2-3463-08df601f96c0
X-MS-Office365-Filtering-Correlation-Id: 92e6e09b-13b9-44d2-3463-08df601f96c0
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|7416014|376014|1800799024|19092799006|366016|18002099003|22082099003|921020|10067099003|261026140227099003|261021121427099003|261102123227099003|261022105027099003|261102130727099003|261009223027099003|261021123027099003|261028144727099003|261026121527099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: 43yHk+T3sYKJNlKJcuMyBYNTd9IS1PUGsMSjP3mXimyU+og4Sr3ZjHfFz/8snJfzpALD19tf3gfAkDa+LKJRFb4wfljJDJ3iOLiubxHhmvI+KGFWXXp+0HSBy61wBr/DKbX1Pg18Vl2i/whRbazOFtwbOn6W8H4py2H6M7pA1ckE1Q4syJKzChIzEp1ZNxe6ExR0399vVsH6n/VgqxHNYqDXP07MCBDowY6YNNMC2yrB7ou4J+hmzoC2jA8V8ss4A0BLaQTdv1rqR9xEjsv3X3+KWwawRQQD+1gJ9WHcbUGCkKWfLQQ9D7gH0TeXDGEi0/On+myxfGtvepdzi3BcpK9jk2Q2hGK+L+HjUOtIQQXGUXOX8AcGp3sYpjVrG83+fEJFWdIIYbM08efdNwnU0F5pZyhMHezUewe6DKTc2aT14fHYnrZ8wOCl+UQvMJDZmpLhrklYEO7PMnnevQ/j6ALeGHOrCvA9iaVv8NBiwAngtGr8/oW1L0mtj1BD66Y6cl5REDnEYzJ0wnVhpxMnCMLmRYBcj9BXIrMm3x0AaxofGnx8bRXJiosBCAVkwCanUPpxCl6svFwc2hR4oTwlhvIPxYn+2ygvKEuYh1cDoOlNYqOAmA09N5HGOwNOGB3ILsz962DMS0IxUwBdOgoJ9fXZjEgx+tw7vAZObDose5WoTKtyG3jMz3ULKxU8yiH4j+4kd6dCxRonF/Z6OO167w==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(1800799024)(19092799006)(366016)(18002099003)(22082099003)(921020)(10067099003)(261026140227099003)(261021121427099003)(261102123227099003)(261022105027099003)(261102130727099003)(261009223027099003)(261021123027099003)(261028144727099003)(261026121527099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NnZURmtGVHo2UE1qTlRmOVBzNmp3T1BRenBJaVlMQ1hHa0VsczJiM2dXQXJ1?=
 =?utf-8?B?eUUreE5ya0Y0SUNsWWtJWWgzL2lKV2RDYk5mczRndmZkZmIvYnpBWU1HZERB?=
 =?utf-8?B?bUEyaXQwSE5Dak15VW54VFJpYUtyNzdScVVWYVN0SXhGczhkdDl4T0dpV3E2?=
 =?utf-8?B?YTdCR0pPSHhIVk1PbGVJOHppSGxBazNXOWV2RDFPazRmaUFWRnMxTmRUL3No?=
 =?utf-8?B?NGNBc0lIaWtPcG5UZDg5RFFvbUE1Rk10R0FCem9zb3VISGVDTURUcEt4YjJP?=
 =?utf-8?B?VmdVTHo2ODdzclc2cXA2MzJmMEZvclAwTU94L1AvSWVqcU04ZTQvZ2llR0t6?=
 =?utf-8?B?TUgvQlZRUExxRGZPOWlTRWRJT3BKM09EMCtYVE5ub2tRVVlNelZGeDduQzZj?=
 =?utf-8?B?cVdOaTZvNHJvMEZYYWswak9GQU95cEIrd2w4S3p6Nk9xN3YrYWY2K2xlUFl0?=
 =?utf-8?B?cjVMM21oVkZFcEtxQnhQWnJZTG5IbWlYMmJWYndRb25wenJOMnRqUXRnV1pu?=
 =?utf-8?B?ckZFdm94Tm9XTW80QktQMmhpa3AxQzRyaXdRSTYyS3VTcnd5MkEwVWNmT2xv?=
 =?utf-8?B?TWpzbGVkUDlSb1RQVXFkS3NPcDI3eUI4Z2tYd1BLZnltTFFITVZRSzhlekZM?=
 =?utf-8?B?N1dUZ2M0WnVVbEMzMkhCci9qSTVTRnJkMndJeTI5cWNxS28vY0lYWFN3blR6?=
 =?utf-8?B?OHllYzBIUFhQbGl5d1RoWmt5MHpBN0J6Y1JpdlNUZCtlVVFOaWhyajZacXNy?=
 =?utf-8?B?cHgxZzliRmxJOWJkQS9JTTVHK0dsWGZZbFRLaC9Ha2UxSjRtSFEyd3BseXNp?=
 =?utf-8?B?TldLTW1MZkNmaFR2alRTNE5tNEllZm0vZmxlZ1VaS2NqZUFTRnlQMkdhKzJX?=
 =?utf-8?B?bnpxUDlyUHhMcWF1Q0djWkpKY2daSmpCRHg2cllucjVtdG5iUGI2Q1FWRk4r?=
 =?utf-8?B?MFBLV3h0MjRJMTJNQVc0UEVDeS9oc2NxNFZQenRFNm5kYWNPM1lEaVlxUFZv?=
 =?utf-8?B?eWhUb0l6WER0M0RhZU9LdEtIbGtMMmZXeDVPc0xwUVRBWnFDWGM1N2xCOVM3?=
 =?utf-8?B?RllUMm9VM1d2UkdPcDhwQ1p6KzA1WWJUbklMQ1owM25iMm5FWUJ4Q1FpZkw5?=
 =?utf-8?B?NS9WeGdzQ1owSXFvZnhLN0cyOS9WR0Y4R0x5dGJERkNIc21oQjhIV1Q2ZFRa?=
 =?utf-8?B?Qmg0NTRYQ3I2ZTJsclVHVVU1RStYNnlwMDVKcmRDeUg1OWIyc1QwMnpGaGxT?=
 =?utf-8?B?NjU3V3JGdWduVEI3Rk1jZ3FSSFJVY2VVaVZOdUo2QXBWbHV0NElqSHcvdHll?=
 =?utf-8?B?WlkxdHd6UzE3RGlmdVNIazNVbXpHZ0dGV1N0M0Y1L0xxOG1qMXk4MFlTZk9z?=
 =?utf-8?B?QkxzR0VBcVM3WlkrQldneDJyQUIrSE1OZlJvSnRxbjE4NXNqYkZoUmV6eDhJ?=
 =?utf-8?B?U3RielExQ2pvbDhJKzRBUDgzSW9GdExtRlFtdmVlQjFGaWFQcUU2dnQ3YkQ5?=
 =?utf-8?B?RUcyN29INlRVNnpkeXUxQ3lEVHBUVU11T2R0K2t0NFNPWmI3WndGK0ZtWm5L?=
 =?utf-8?B?SlJKTHVpOXRDOTV1TkZjV1k1alhNUjdSdjBGVzZsQlpFeWlIZ2N1dWRhRTNm?=
 =?utf-8?B?NzFuMkZWTU0rN3YwVmM3eVp4N2V1SU5ZSmM2MHBrY2JQaEtKb25JQ3I0R3k1?=
 =?utf-8?B?a3Npa1B0Szd6Z2ppaU9MZFNSMEJzSXA1WkMzSERCL0JMT1ZWekFWbmlZREpY?=
 =?utf-8?B?eVd4amVyVm51bmZ0bjljVWIwMUpBYWdnNnlwVm1HUm80bXNaVTFNSmFmVTFk?=
 =?utf-8?B?bXVHU0tYcTNvekQvMTZPckNXa2h1WWd6dUNVemplS0RMcDFMT3hIdzFzaVJk?=
 =?utf-8?B?SWFrRHJGbERpS0ZRbUtlTW5lSW9qa0lXczBSS1RYbzVOK2tTOTB3S08wQVdn?=
 =?utf-8?B?bWlrMS9Gb2xkRWpsa3hMVlJxcXZLRklibHhFNkgwam1DVFFqYmF3WUpvalhh?=
 =?utf-8?B?blBORHN2dG5MU1lDbys0Zk1DVlNER1ErUE9XMUZuNlRuNkRCWGtYbFdzd2k1?=
 =?utf-8?B?a2F6Z3pNZTRnT2M4Y1UwQkFubng3dXhaT1FxZGhhUWdacTUzZEtDN3BMNkRN?=
 =?utf-8?B?MUFYb3BDaDlTTkdNcXh1RlZuemR5bExVODYxcTZ4bVRBMEVzSmNScTVMMmVB?=
 =?utf-8?B?RFErdkIzZWNadjV3eDlJZjBPeTgyMVFYWDZ3ajhSWnk5bGQ0WnpjZzBwUW1S?=
 =?utf-8?B?VmJCS1F5UG56YVl1RFMwZzZNVUxvOWVVSDUweGVRYzlmaktodWttV1BjdGd2?=
 =?utf-8?B?SGdFemFKTm1rdlB4RGwyd0MzV2xXUjZlRi9ldEhubXJCamZtTmVMQT09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 92e6e09b-13b9-44d2-3463-08df601f96c0
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:34:50.0442
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fVNeys1l+z7EoITVsdaMp2sBj80ht8vwokCy0GJyPet9ToxypMe+Ia/IGVgv8atqV1SQaiMG9ffkbDbIh78S7Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB11529
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_033501_877760_AC430C8C 
X-CRM114-Status: GOOD (  14.35  )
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

ufshcd_dwc_link_is_up() returns 1 when the UniPro link is not up, and it
ignores the return value of ufshcd_dme_get(), so a failed read of
VS_POWERSTATE is also reported as "link down" with the value 1.

A subsequent patch exports this helper for use by other DWC glue
drivers. Before doing so, make it follow the usual kernel convention:
return -ENOLINK when the link is down, and report a failed
ufshcd_dme_get() as a negative errno instead of its positive UIC result.
Declare dme_result as u32 to match the ufshcd_dme_get() parameter type.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/ufs/host/ufshcd-dwc.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/ufs/host/ufshcd-dwc.c b/drivers/ufs/host/ufshcd-dwc.c
index 21b1cf912dcc..71433b4d04aa 100644
--- a/drivers/ufs/host/ufshcd-dwc.c
+++ b/drivers/ufs/host/ufshcd-dwc.c
@@ -48,20 +48,23 @@ static void ufshcd_dwc_program_clk_div(struct ufs_hba *hba, u32 divider_val)
  * ufshcd_dwc_link_is_up() - check if link is up.
  * @hba: private structure pointer
  *
- * Return: 0 on success, non-zero value on failure.
+ * Return: 0 on success, a negative errno value on failure.
  */
 static int ufshcd_dwc_link_is_up(struct ufs_hba *hba)
 {
-	int dme_result = 0;
+	u32 dme_result = 0;
+	int ret;
 
-	ufshcd_dme_get(hba, UIC_ARG_MIB(VS_POWERSTATE), &dme_result);
+	ret = ufshcd_dme_get(hba, UIC_ARG_MIB(VS_POWERSTATE), &dme_result);
+	if (ret)
+		return ret > 0 ? -EIO : ret;
 
 	if (dme_result == UFSHCD_LINK_IS_UP) {
 		ufshcd_set_link_active(hba);
 		return 0;
 	}
 
-	return 1;
+	return -ENOLINK;
 }
 
 /**

-- 
2.43.0


