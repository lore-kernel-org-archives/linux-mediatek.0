Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4638606A68A
	for <linux-mediatek@archiver.kernel.org>; Tue, 22 Dec 2026 11:34:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aF1FFkki;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=rNreDS7C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:
	In-Reply-To:References:Message-Id:Content-Transfer-Encoding:Content-Type:
	Subject:Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=C5Te3JGG3fnGPpQd/lGjWSbuSs4vGjYok1RuEnMvc08=; b=aF1FFkkinu1ig4m1LdUdjwHk1F
	oOMCjznyvxN4bZodK3dwwFNYo5NyZigwkUrhDxEpMDPuiEPrdmA/qvXUJMx9c9Wfi5kTrsrENAtoX
	FYJpuoSgReZ3rKaRvc1ZBbIHs4uHC0649uXclqpbkSZpIHlzOtlAkWZB8MiyrmJTcxyt+0drN42VM
	pYkzemkIjU0+nvebWyAeR2ds7+KC0+s7bkdshTD0cAqmSwDcANpbTuAgtCmF35nxO0Bc/IhVEc+1a
	xVk1uAcONESCmF6/GNnv3BBA+JExrNSv2Rx7sfgVcWHsgBHUSJ9suFNxRYtVwdUt+0vk0GsxIunlk
	Qqtugegw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfy8x-0000000AVnj-1ZAP;
	Tue, 22 Dec 2026 11:34:59 +0000
Received: from mail-westeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c201::1] helo=AM0PR83CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfy8t-0000000AVl3-3bHk;
	Tue, 22 Dec 2026 11:34:56 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ROnl6p0gVldmUJbo2R+aL48rLAesobNi1LofM5Jk5JUeq4SATtkJLOCZdBToqjjkE9qY4deZxWpBbYINlekWst18vXhHfB0+QvBHlMXnRAWL/1hwpFp6J2eMT4UYbR6dJFoarKv1uCUO/8BmUBjOd+EZk+RcxAlNE+o91TfjnJWRnBD5nU14iAtQXVgyw0dJG87zW6znDQBiClSzuQYK0avDhd59ueityo0PVwBeX9jljNcOK6c/inOQ6Eu8yr+DlbPKVbYBCiy9rv+PUE3HgLCnEX77UJOoh2WPBBh9S2dekhXZeM7gUCcq/VnB7xCbWnvonoSjEnpZVk40iFRVqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C5Te3JGG3fnGPpQd/lGjWSbuSs4vGjYok1RuEnMvc08=;
 b=OIRS6/Fd8EHhyhzWANxDfvYbiTZy3zWOXT3NYwF+19rlBNsWRRwxLXFDMz5BTyfYXMr/7WD8lQ1mEC0BlJhBsLlLms59i0I0BisEg5V4GauOnrYE6MDbpu1qyuZUtxzyLmga+PpzHyA/Gwv4mynrtCtXT7CLhwxv2OsGQcm7igc4IeyolMOuw9TXyg8EUdcL8liCE60/m+t2l754wh5zFgCRvqxTaeXhDTXesnUfcPHxHEhSa6Nbc9KQd9MV/IzCAtaLA3VKlRT91VdqYDe4JA35RKYvHTSat2OHLd2U5g2N1fGOvytN7bGGCjy+FxvF0trTC66rMQUtnm8f3q/clQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C5Te3JGG3fnGPpQd/lGjWSbuSs4vGjYok1RuEnMvc08=;
 b=rNreDS7CVFFIBq79qnZfGQYpu9NwZtLM6YzALhbfaR8YCyJHyRRy7/pnkeqVhNg72xs5pCTYPDPUGxhZSERPhi0kmg3+VMrkgg3IdyuB5lBJHfCIWo6qyydyBqZhfveatGdPa6fchisygL8F3i5IHewqVEcpkEPs8aQgR96UL+W8T+S/WHUYGmYi+WwQNBLaDavMLzmBV8BUn3dJd+JJ21QkBjlTJgkOoQZSHqQ+8ZQ5vaxYLBoFKGh9UgJhfPUuUDWzWmRSAr3aYKJqZjhImEoAHyYkalqj1gXPwcHelFPy3Oxf3ufakb4tKhUF/ogvoJ+Aj23qRdHM/5AAlCGXpw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by GV1PR04MB10702.eurprd04.prod.outlook.com with HTTP
 via P2P; Tue, 22 Dec 2026 11:34:48 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 11:34:48 +0000
From: Larisa Grigore <larisa.grigore@oss.nxp.com>
Date: Tue, 22 Dec 2026 12:33:51 +0100
Subject: [PATCH v14 01/15] ufs: core: Return a negative errno from WLUN
 suspend/resume
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-ufs-s32n7-v14-1-3de35659645a@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797939275; l=1618;
 i=larisa.grigore@oss.nxp.com; s=20261114; h=from:subject:message-id;
 bh=6Kdrs+6/DLVfRovhyYirZRxAHv2K92XtEVz1mCdzwxw=;
 b=/kkpElKDVrytTWV+Io+l8Y689ZOUsS6QpqNtw2pfwlPgi+z1FYy3eyQkzmnHbd1rvpqeHSKfD
 QV8ot9suhY4D9TDy0HetWJO4eEL840ZJH5Z1gKNs7ZuK0pX8LcLUI0d
X-Developer-Key: i=larisa.grigore@oss.nxp.com; a=ed25519;
 pk=Jpt52sb6ETKTtvWjUzhz5Sv5FjB9AEg9QKCcbpWFx3w=
X-ClientProxiedBy: AS4P190CA0034.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d1::10) To GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|GV1PR04MB10702:EE_
X-MS-PublicTrafficType: Email
client-request-id: 833b99d9-1600-4974-b611-5c298cc3dfab
request-id: 038a0948-35e6-4638-8f4a-08df601f9585
X-MS-Office365-Filtering-Correlation-Id: 038a0948-35e6-4638-8f4a-08df601f9585
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|19092799006|376014|23010399003|366016|1800799024|56012099006|11063799006|261009223027099003|22082099003|18002099003|261021121427099003|921020|261022105027099003|261026140227099003|261028144727099003|261021123027099003|261026121527099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: IjnMMRrYzTThjnCXppKWqv5Hvg7X2MD1vUQS6pWBg0RNs6KbB+Qsqg6n9CHA7AYhO/rYJoDxkPaZp3kJ/aTeXaSw1RzihudhbaK1b8QK+TQ00ltQquZWsN2G3b6m46xH5oc49nOKgg02Zp5g8Apy3+xX4/FVjBCOM6DxbQVfSIrE67z8ONKegDL5e+UQFpNmq4a4iHYjjaZ5BY7FIfmzoXuoDgvO8ioKxMneLLMtauqhFBU0YRRdxahV7zL4jP1hGOjmEraTfmap1Bs7iR7h/AFL4y8j/zJOg1TZq1ifV6XeGjDeg6fpJiKCNWn3PtAxjL0QCrWgGkQnH9/ECMwmtNBntk4NShKYkEWxJApTASENnLlORZZr4mi5lp+zI88GW9u8gfrVxcncnfW+ovGtW2dZxu6IkxCEyUZUpa12morky1k/gnI9U8EolGgDVFW8IJrhi5z07v+Kh5MCuRB/BQlcadUvfqa285hWmqYLcTM8HfTd7OQwRIZidlXcvyaR9W30DdilcaCmlLwNQSMEBcascC9/eqSgmv8lh2RJ9V2VJABNc91bxFbFSkEbhGuZM06pIdP+8FQYQA/fMXvocSt05qmvrCJoEcgJsRPExrnQeji9wE6Isl1Tieke4H7XduIBGc7LHrm1j03FuCQLRV1Gagnqc/SUaKVf5uxmQrb4Ium2oWOIeMrEKxuMwsTzVJSDH+IJ41BDGKC5RTMIIw==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(19092799006)(376014)(23010399003)(366016)(1800799024)(56012099006)(11063799006)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(921020)(261022105027099003)(261026140227099003)(261028144727099003)(261021123027099003)(261026121527099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YngxU3RoK0VkK29Bc0h3KzRJTzMzVElRZ2d0bUU2L2M2MUNxVTNhcDJSaExq?=
 =?utf-8?B?ZTdUSXpWeVgrVjVUT2tQR0pJdHVjM1V3OEVGZTY2SHBwZG9ZNStmTmZ4dGEz?=
 =?utf-8?B?N0MvM0dTOWl0ZlUyd0lOdlUyVXlOR1QvMXViUVRydEo4VWtPL25vZ25FQzNh?=
 =?utf-8?B?VGRvT2h2SStFYnhlbGFiS3F2QTlKcmxxZXNYUjkzdkJQZ2VlNnU2eVhEU2l4?=
 =?utf-8?B?MDJrQUFyUUUyN0VMTVZzR1NZTHVwN1ZYUlN2dDRZazNCVmhMdXIxU1VickV5?=
 =?utf-8?B?RWVGSGV2K0hGWHdZSDJyK1VWZElFZzU4bzFBL3RBOEJoa3BZb0JrU1RVTmoy?=
 =?utf-8?B?S3lyc3pwUitQWFdvM1NzcWlCQVZqcmlFNzNIRk12S2dxdmxzbUxjZTZ2aCtJ?=
 =?utf-8?B?dCtYUUJMV2lQWXdQUG95VjhoaFl3OC9jRXJLYUlGZWphUTU5LzdraW9jK3hD?=
 =?utf-8?B?TGdnbGtvamVqVXlQT2VGcWtRazBBOFdFZGE0MFEraGVmQTBpbGM1SlJYWGE0?=
 =?utf-8?B?V1VocmorZDVjRVJkMTZhditEY1Q4MVhEZkQrOUh3YnNaZXlEL1haTDZFY0Q5?=
 =?utf-8?B?WXNINFk2WDBZL2EwU1hlS1Z4Rm5YWHcxR05KaE9xYm41Tm9GLzc5VTJkZmUr?=
 =?utf-8?B?cUNwQk0xMC9EOTliUlk0RXQ0SGlSNHg3MkZHQkhTY0pIZ3dsdjgvVlhBRFdZ?=
 =?utf-8?B?SlRGUjZVWmlCYzdxTEVDaGIzNUlVRnMzZlFJbTk2R0NkY0FPZHJmVTlsanZj?=
 =?utf-8?B?aFJTNHJRdmpkbXhWY1dPV1JoRndvUnJIeE9OYW5SU3QvMUk4cDlXUjJROTFT?=
 =?utf-8?B?eEJuREptMnZ6elh3VzBITGJ0N2Voelhtd3NiQ2ZjVDZ1T1FhY3Q1Y2M4UDMv?=
 =?utf-8?B?N3pFT3JySi9UUWZJZ3dEVzU3R3lQVE1OVG5naGVrSjVsTkRxWEZrR1d1RVk3?=
 =?utf-8?B?eDFweXp3dmtrays3N1lHY0szcnlURjY4Vm9HK25Fc2RUUlE5NVMrZW12LzdV?=
 =?utf-8?B?MjRxb0lPZUM2WHgzZWVGZFNKTTM0N21XV282WG1LN04vZ05JTy82aDlXTzFN?=
 =?utf-8?B?ckpKemQrLzdpUEdWQmpLNWt3SDVEaUdQZFJKcGxaSTBQVlVrMTBqR2FrblJP?=
 =?utf-8?B?TmJVUm5TUm1SdG41czFPRm83TEVZSG1rcFBDcXhrLzNyNGJOblZrNHJ5M3pZ?=
 =?utf-8?B?cFMyMmdiUXZzclRKS3JXZUJUcUtlY3RIRmRYb3R4eWx1M0txREFneEJpUjdU?=
 =?utf-8?B?VnNwVk16Q1B5UWdzR1BNNmFUT2xUY2Z6RGFQWnl5d2hjVzBCWEJkUnFyTHhU?=
 =?utf-8?B?K0NHekp5SG16OFlPb1lxRDVxa00weThQOHBQUUxTajRmQmZDRjV3VW01Vi9D?=
 =?utf-8?B?NGREUE8xWFhpeG5obVo5ZnVlaTg0YXlKVlZ0WGRMdDJHdzNhVzBQSFc5MFpH?=
 =?utf-8?B?dWhLdHJYV2FrMVA2MTZhdnE0SVM3QXJXVnYyMHZOVi9zSUVqV215dC94cHlH?=
 =?utf-8?B?bmdaNUM4ZkdDWmVpSDgrd01VMDNkVzdNZE43ZnUwWFVlMzVSWTlIN3Byb0J0?=
 =?utf-8?B?L0l4cnBlWlhaWjVLNXhzT1RFdmdSelMxRWdlcXVISHdxVTN1NWdKdEhmU2lY?=
 =?utf-8?B?Q3BLYWk2VGN4Q3A5MTVqaVhlbmp1R3Voa0xLK2VEbThtaGFUOWluckcxREdX?=
 =?utf-8?B?Q1JtSjhZVXZYMUNsRlVBNkJ4dlVXNEFxdGFYSnA0QWk3ZjFsUEVHakdXV09x?=
 =?utf-8?B?STUwNDkzM01TTkxmWWROZkhhbmN4ejc4ZldDa0pxMmZsMlM3MUlJa3RLTktv?=
 =?utf-8?B?L00xNnlmRXdCTXBJUGM2bjBZZkdKbDhmamtTamxKZW5TRmNSdFNLeWczVXVL?=
 =?utf-8?B?U2kvTUY4OExVSm9wNDEvS2ZYMlRoR0RNS243eGx0QjlQWW9wbXZuSXNhRWth?=
 =?utf-8?B?RnZvWnkzUDhSV29NMC9ud0NlVDVKTTFMQ2RTUXZIUEFZT0xHTjN0Sm00aWhx?=
 =?utf-8?B?VFdZUjJvWC92bHRYaEY4eHBJMGUzeHMreTdaVnJkT0NBbU0zVUtqeXloQjd0?=
 =?utf-8?B?cUZiY2pvYnMzaEVUMkVJR1QrZm0zRUZFemR1TU9SWnhsRFd0NklqNEpwbWpV?=
 =?utf-8?B?ME1COTFZZ2E3ZTNhVkFvaXVPK2R2c3hZRnhtVWN4LzNheEZBNExsWHdnTm8y?=
 =?utf-8?B?R0pGZHpDbm9HeXB3Q3MxUjFNQUhZaUFLb1c1UDhUU2RXOUR0cnQzNzM3bCtL?=
 =?utf-8?B?RmplR1FiYnRDOFdVbWNNMHJab1NRTW9PTlVRL1laQkZ1d3BoY3I0KzJZL2Jm?=
 =?utf-8?B?Ukd6M2RYTldMRUxhNTBXUTlhS0txS2MvODA1ek84OE5rQWpWSGs5Zz09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 038a0948-35e6-4638-8f4a-08df601f9585
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:34:47.9791
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: G4BJXBMAZhtMm7/U4VxYuWyGR7C1vuMy4UbWJ1IfMSk1QBCeJ2oZNAdvasBniuyJ70LMDwOJyL5/Qlw7VrW4Zg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB10702
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_033455_911122_DA6A6E51 
X-CRM114-Status: GOOD (  11.39  )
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

__ufshcd_wl_suspend() and __ufshcd_wl_resume() may return a positive result
code, e.g. from ufshcd_link_startup() when DME link startup fails while
restoring the link.

The runtime PM core treats any non-zero value as a failure of the WLUN,
but rpm_get_suppliers() only checks for a negative value. The LUs
consuming the WLUN are thus reported as resumed and receive I/O while
the WLUN is still suspended.

Convert positive values to -EIO, as ufshcd_init() already does.
Do the same in __ufshcd_wl_suspend() for consistency, so that callers
always get a negative errno.

Fixes: b294ff3e3449 ("scsi: ufs: core: Enable power management for wlun")
Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
Reviewed-by: Peter Wang <peter.wang@mediatek.com>
---
 drivers/ufs/core/ufshcd.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 602d01434852..ad9c895a4867 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -10561,7 +10561,7 @@ static int __ufshcd_wl_suspend(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 		ufshcd_release(hba);
 	}
 	hba->pm_op_in_progress = false;
-	return ret;
+	return ret > 0 ? -EIO : ret;
 }
 
 #ifdef CONFIG_PM
@@ -10668,7 +10668,7 @@ static int __ufshcd_wl_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 		ufshcd_release(hba);
 	}
 	hba->pm_op_in_progress = false;
-	return ret;
+	return ret > 0 ? -EIO : ret;
 }
 
 static int ufshcd_wl_runtime_suspend(struct device *dev)

-- 
2.43.0


