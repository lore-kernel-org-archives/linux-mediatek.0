Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F47606A68C
	for <linux-mediatek@archiver.kernel.org>; Thu,  3 Dec 2026 14:49:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QPuzzWo0;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=lCnpVlo1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=g3MAlO9+ebPsK8snSAETozYA+7CAUrV4uoTb6iYqUp0=; b=QPuzzWo0KfHSqOC8lpDC+pKy+B
	7O7mea62R3bK7+ncHcUG8KL0X6yg9jFqRGD133gPFVzYxugeUg7GvkfsYUGYUWewYGAvtcPXD0Aqf
	D76xCrWMNbcfRhq9UKluY7R3iLYs/sh3dje0Kc6V6ENfY29FS45Ye8iONqx51P+Q3IEaqkdN6uEXM
	6VLzR2ypzZb2FR2ZfQ/mYxm3iFaCZ/j8+Jj2AidUubFUGwTEFVVgvXuZv5LXxAw7kvRzns/GDkGzt
	v6VfXg8nWc0hzI9uPneKgtpi5RiBncQj/YsHhchwNT0vAeP1RqRJ46iu/2gPl+pcdc7DdsMNC67UI
	zY1rKIdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ884-0000000F03K-1pTD;
	Thu, 03 Dec 2026 14:49:48 +0000
Received: from mail-swedencentralazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c202::7] helo=GVXPR05CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ880-0000000Ezzt-0ZjM;
	Thu, 03 Dec 2026 14:49:46 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ix8vegdbCg1X7mFCuxtKKFq6YP9g7IlvxI4zLNEgiU5+SsuLLbmPcDUnmO9TsWoL5lAiZfkBYd94nBx294aC2OqEEOkK6rVnXuXEvL5772Lt4pqSdaqhVbrIGAfaqHgtzZ2z4UE0bzbhVgYQDOwFPQ6Tv0QNECH1wRyCKTkthyOs6tIHBxYCbrmecgoSYpppK/ZMF4v7MMWkxsnDiEyljkCqVtvSAvQtf0rI+Q7p8NbnQ1hVbCbTOK2VqWNabi/7ysxtsy8vt+53PcrNzGcWj/kELqLk8GJ9LQXcVIQqueMJqI1MIy5rhiYdUnjcyBf2MX9fvA+XMGkGieymuXijyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g3MAlO9+ebPsK8snSAETozYA+7CAUrV4uoTb6iYqUp0=;
 b=N3Vd4WON6SUvvAWfipGbSjZH8RZ7REVLsv4Zqn/JQGNv99krSblwJK/MQyIMjUagDFN+Uhg82wu33oKjcTVdwtLfrJ81PoruhMTt5F/zjsZ7ikaO8wA1HJe0/XkEUN3wWqLVCWvzzHk2PvgzFiRWJIJcOmikBCbiKy8wO1C+poywxh2Tzrcs3X6qRiNVTEvU6qKssEq1Dj/rBvCYhHXX1y44fsS8aNLPIFLNanFeZDHqAWjiZU/F8jtInOAK3kD+kK/iXHQTSL3XVCxaQkQIhD0OuFyYeKrB54Jl9ByPFduxZ7CGJ2iC+rjMgcsLl9K5Lpfv16sW7GItAJ2y7aAafQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g3MAlO9+ebPsK8snSAETozYA+7CAUrV4uoTb6iYqUp0=;
 b=lCnpVlo1/cxb1CYrQBwkniAiDpTjFNdmDXx2c9nMcwruxAz2/n9y7ekBy+1I7bmhh+ziGg93f0ehykcdQgHbdj8y1rxo+4+zhO0nbdRvTT0p/citWpw4PRVSz2Czm4Kl//1pesxG0IHj5ZFFxJi8y1UKDApWoknd2hz9LPjL4H23RytSXzrWzPck319qh5inpjJIUas9O/vaqpLJ/iK8OzZnQqFP8luTx3mOyCSlxN7uAAdnKQA6QwUy+Jm+0FDel2XnzedhqLh7JiPcEsOVHMJWHqgS7tXJcJEeFJALmxtxi5N2p8ixVXhhhuKnow34v31ej1CbCKIHBgsXD3Z/jA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10) by VI2PR04MB10116.eurprd04.prod.outlook.com
 (2603:10a6:800:226::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 14:49:33 +0000
Received: from GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49]) by GV2PR04MB12558.eurprd04.prod.outlook.com
 ([fe80::cd9f:102:ea58:4c49%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 14:49:33 +0000
Message-ID: <0f8d6645-935f-4b8c-ba59-72f5c20cb28d@oss.nxp.com>
Date: Thu, 3 Dec 2026 16:49:28 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 12/14] dt-bindings: ufs: Add NXP S32N79 UFS host
 controller
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: "Martin K. Petersen" <mkp@kernel.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Rob Herring <robh@kernel.org>,
 "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
 devicetree@vger.kernel.org, Ajay Neeli <ajay.neeli@amd.com>,
 Adrian Hunter <adrian.hunter@intel.com>, linux-arm-msm@vger.kernel.org,
 Peter Wang <peter.wang@mediatek.com>, linux-kernel@vger.kernel.org,
 NXP S32 Linux Team <s32@nxp.com>, Asutosh Das <quic_asutoshd@quicinc.com>,
 linux-arm-kernel@lists.infradead.org, Stanley Jhu <stanleyjhu@google.com>,
 Frank Li <Frank.Li@nxp.com>, imx@lists.linux.dev,
 linux-scsi@vger.kernel.org, Bean Huo <beanhuo@micron.com>,
 linux-mediatek@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
 Pedro Sousa <pedrom.sousa@synopsys.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, eballetb@redhat.com,
 Peter Griffin <peter.griffin@linaro.org>, echanude@redhat.com,
 Chaotian Jing <chaotian.jing@mediatek.com>,
 Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
 Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>,
 Manivannan Sadhasivam <mani@kernel.org>, linux-rockchip@lists.infradead.org,
 clizzi@redhat.com,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Heiko Stuebner <heiko@sntech.de>, Matthias Brugger <matthias.bgg@gmail.com>,
 Chunyan Zhang <zhang.lyra@gmail.com>, Can Guo <can.guo@oss.qualcomm.com>,
 Orson Zhai <orsonzhai@gmail.com>, aruizrui@redhat.com,
 linux-renesas-soc@vger.kernel.org
References: <20261114-b4-ufs-s32n7-v11-0-dc36e11919d5@oss.nxp.com>
 <20261114-b4-ufs-s32n7-v11-12-dc36e11919d5@oss.nxp.com>
 <20261114-bouncy-emotional-mushroom-fcaf2e@quoll>
Content-Language: en-US
From: Larisa Ileana Grigore <larisa.grigore@oss.nxp.com>
In-Reply-To: <20261114-bouncy-emotional-mushroom-fcaf2e@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0047.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:92::14) To GV2PR04MB12558.eurprd04.prod.outlook.com
 (2603:10a6:150:368::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: GV2PR04MB12558:EE_|VI2PR04MB10116:EE_
X-MS-Office365-Filtering-Correlation-Id: 7ca1f78f-b4b2-4bde-bcf8-08df514ca48b
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|7416014|376014|23010399003|19092799006|56012099006|10067099003|22082099003|18002099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: 8+fNLTeT/MCA6p0bOKjVAq/iaoic2a9zuMTcfc6Sreua3frR3dy11YiEW/RJkE09sWoDifu+q+PTSaRCVq3Qcs4dqdrJM8FJ3aV1WeoSB7Z9eaztf43a8IHT0TcWsDAVsW4MPieiqy9hWGclAOLr1LMmGFuqzTVkzIOLvvnuiBHk/7nhrTGGJP6ryMrAA+aiZzohkMxS+gSs3d3RN8/llsVkc/VxtPwxkU/XNnvAwuVE53X6J9YFn9IRgKJL1vdACNP+S35ri6JM9Yaa9xrAiboMF53n46UYMm02yKelupaQbNqsmKocAQ9M3dWr4wR2vB4TmupozNBTpjs+Hpe3ClmqW6rY9HRZwcFoTXcCGJhjafXWD0zt6U+pfq61alpvCnRPBSUhVQfyBPsV703mMz6ODl21QjrKMnf1uuNhD3tzOJggVYb1qQgzz8maFchRWkhxmkKaiBNj3LdBAmMAoaejJlUMnnLizTDQni4vkHRUXvX0+Kj846BWrNDiSqbilYFiXStaIjGzDjnLg1P4ozIgwJx8PF1O5GaLqmnPJQ/sLNwk3njy1edgawdx659pY0AuPFv9iTZcQRSqSrOqcdm2QiBTkW0YErc6u3M560dNo834uG8/LJz+tEx1fJMgTa6z29M1N7pbXPeO++XwgY/FqgLqPnBD9zdkZkjsvtg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:GV2PR04MB12558.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(376014)(23010399003)(19092799006)(56012099006)(10067099003)(22082099003)(18002099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dTJycUNYR3BlcHR1ZVFDZVhzQkJZWWtnblNJK0ZGNXc4VGlyN1Faazg1T3Vy?=
 =?utf-8?B?bm02ak9IeCtHblN5TTZFQzNrTXQrSzVUckJ2aUFjWUFGRkVUSEp3M2Izbm1k?=
 =?utf-8?B?czNjUGxPVDNwaU5EVmxkaGF3dTR5N0paa09VL1VDQlRCN3hjdEhXUXpZQnln?=
 =?utf-8?B?U1FhRTBpcDdlNVI1V3NlV1pXRlBJUFVQYVBrZWk2T0RjNEpnUEh5N1JsN1Bl?=
 =?utf-8?B?eWV1TWwzUnVzSDVQMW42cEJvalcwR29HSjRBRlN3K3FQM0tWcGZLM2NMdE5E?=
 =?utf-8?B?dTJNaDV0ZWNPYmpNMmVZT0hWV0g4ZFlFdWJmUm5ZSHJMWFV3WklsdklKRklU?=
 =?utf-8?B?VEp3YjMxOThHWmFKQVFRNStXK2xvbE9wWUJmN3Q1Rm9UYytsWHdVdVFlVDE4?=
 =?utf-8?B?ekt2cW9yTG5JZlRtT0QyS1hweGMySFZscmd2MFdIUWNteHZ5SkdyRW00c083?=
 =?utf-8?B?MVNkY0hiSE1vV1liSU5JZFFMa3djVm03NXBjdWNtdUlMLytNSFczbUlyU1A0?=
 =?utf-8?B?ZXlEcndMWmdUc2dWa0NKaUpwTUJyMzU2NnZjaTc0bExpVGFmcUpvRnB0NURr?=
 =?utf-8?B?eUZtTjdnQzhPVHljZXVqR1FnTWxPaGdsRkhSclAySDhCM1BzT2RrUEtzTXZD?=
 =?utf-8?B?b3V1aVNaY2xmd0tGREZVWTN0WUU5VXJTUWtOMnF0V1hFalpZTDVxWlI2QlZq?=
 =?utf-8?B?ZkFJbnhBUGlXNWZOaFZKN0dwRXp6bmI2TCtTM01BeVM3YnBLRitUbFJCK3hD?=
 =?utf-8?B?YUNhK2ZSTXI4c21yaUdwUHY3aU54VmhtQ2JRYXlvNkYxbUNHQ1U2Rms0MmZ0?=
 =?utf-8?B?T2RBWU16Y0FYNTRrK2g2N05WbHl3S0oxQ0VjK3BiZW9IRlh3L1drczBpQ3FV?=
 =?utf-8?B?S0kzNjB2aHZHUXdhN0JZUUxHc0RkRjdWR1RXL2trdkVoNWdrZVd4MERHZjFU?=
 =?utf-8?B?UVNGaCs5NmExbnluM0FsR3Q1a0VKVTQ3RWNZenFZdC9JbjVHWHRhQTFhejIz?=
 =?utf-8?B?S2FwM0Jtc2RFQXhWdm8yejNvYkVraDhmREdxS2RXbVNaQXVHK3VyME1BdHJ3?=
 =?utf-8?B?aGVENG5nMGNzUWJIdXl1d3NVaE9FWTBjZEdma0Y0U3NsRWQ1Nm1KZXFRbThU?=
 =?utf-8?B?OTVlM2pPYVkxZ2NKOGxGNEZUZWp6dDY2UkxCNzE4Nm9Sc0ZQaGs4Nkwxa29Z?=
 =?utf-8?B?QkkxSDBqLzNGOUU2NlJzWEhyT2VabFJ3VWR3ZUNjNjc4cmxSSWZ4WFVjUlpj?=
 =?utf-8?B?N2hzYWFFcDZLMjF6SnFxRmRsSFBXTHNSMUZidjVPTEE4amEzd2d1RVRjbjF5?=
 =?utf-8?B?SDgyVk1DTDZPME1BeDBUQjFUNTZFSE9EWmhUVDZ6L29XKzFBZEF4b2t0T2Zs?=
 =?utf-8?B?a1J5cFF2bk1XZDNRWWFTTjZ2a1FQWURuckhQb0xOZHRGbkhmSDRHYjMzbll6?=
 =?utf-8?B?eDNpbnVXTUhSR21qbTJMWGVZOFRncFUxSzZBV2l6NWREVmpaakdrclZsa3g4?=
 =?utf-8?B?dFVPTzhxQW9MS0tnMnFMRXFQTEhJOGwrU1ozZnBrb01pVjhHYTkzeDVFMW1Y?=
 =?utf-8?B?bHd1ZUtRbFdRTjJVRXI4WUVOZHdETW42a0QvUmN0WWxHd05SMXVNUUxCUnow?=
 =?utf-8?B?aFlPbW55YlRNY1JwV3ZQTTcyYzFCYXIvQmdNbExxMzZRcjh6V3ZjMTZKTmZ6?=
 =?utf-8?B?c0c3eUNhL1hRRjVqSlRxMDYyd3NwM2VRT0NySGtGSW1sOUphbjFMTFhVZENW?=
 =?utf-8?B?YjdyclR6d0dVWEpjb0UzR01wY1dIY2ljcVZDUmhGNFI3dThXdFNRcmxBenZW?=
 =?utf-8?B?RjdRcmJQYU95QnFnb2lhbnNIRkd6bVdQbVZxejRvcGJoQkdQSDRxLytiMS9m?=
 =?utf-8?B?ZGI3NEcrdUhCZXZpNlVjNWlXQ1ZzNDFEa0VVbXJDNWZiaWJhb01tcnlvbTd1?=
 =?utf-8?B?UWNRMllDLzN2a0VKeFVVRksyblFNalYzcGZpR2RWUDF1TFJaV2pKeTFjbCtG?=
 =?utf-8?B?RlNUclZOb3o0VWNQNk4yUWlFMGNlZzd1d2NCeXlmWDBxMlBmL0tIU0NPN3Nx?=
 =?utf-8?B?UmFzYXN4ZWZ3b1Qxay81Zkk1NU9nQktuMXJrN1BCWE9PU1hZUWtZamUxenQ2?=
 =?utf-8?B?S1hoaDFRdnpXSmc5bmhhaHBkeTZsbjJWRHdrZzBiblB0RmF5K2xobUQyc3dR?=
 =?utf-8?B?eWhqL0NPQ05wSEJITzJqQjdFazNQUGtCNlJTby8vbGRzeXlsSksrRXA5cGlr?=
 =?utf-8?B?MC9RNUVUNDcvYnBWMG16STcyRHFWcVIxMll4RnlFMGF4UUVZOXlsV3M3OFJv?=
 =?utf-8?B?aDZZM1BPdTN4RVB5OThVbmYvdDdZOUxLOW9yMzlMR0Z6WDVCWUJkTlU1VXJW?=
 =?utf-8?Q?kCC4jYG/X/pj1Pw4=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ca1f78f-b4b2-4bde-bcf8-08df514ca48b
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12558.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 14:49:33.2120
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2u4+crIofdvLTxNtXE/z03LaOB+I/BeG/5nG4m0zOClIfw/b/c7PnB+z2o29UdSVXrlIAWUAAgP0EePTAxBZwQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB10116
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_064944_212070_FDBD0A12 
X-CRM114-Status: GOOD (  11.01  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/14/2026 8:02 PM, Krzysztof Kozlowski wrote:
> On Sat, Nov 14, 2026 at 12:55:44PM +0100, Larisa Grigore wrote:
>> +  clock-names:
>> +    items:
>> +      - const: core
>> +
>> +  lanes-per-direction:
>> +    const: 2
> 
> Drop, this is implied by the compatible.
> 
> This makes sense only if UFS device is on the board thus the actual
> lanes differ for one SoC.
> 

Ok, the lane count is fixed for S32N79, will drop it in v12.

Best regards,
Larisa

> Best regards,
> Krzysztof
> 


