Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BFC6606A680
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 20:10:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UAg/8PZA;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=rJB67M25
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GPqmynLohwWFjTl4NM/D2msYI6hU94kzuB2wLUnW9e4=; b=UAg/8PZAFCKjOPo8BdUMj+xRGN
	s/EE7bkGL05uXdk6FbQ1FKbmSt09QR+Z3GA24zNt6mK71ukfVYchXyaJUQjh7MSaGeFYHwkUEltu+
	SCrxvUw+hy22yNsAozcrwFonnVwNMtHjntI1ByisJ5vmTGPi7yByHZvzBCHxFFBjGzx6xy+eesc65
	JQYkPfZhcHhMhi8lex7UEBdRDAYOe3QMApAyKjqNSxyaf3i+1Tjx3auUaZs/sQbPQgA85QbxiL9ox
	oyTi8iyccK+TZp5fT/7YHe9+KHMDtHzUY3uRPvMTV1Cgr+ZRLZ1/XwaykzwCcPLGXhSEIR9Guha8t
	aCqhMxoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUBL-00000009Iw5-3ADA;
	Tue, 01 Dec 2026 20:10:31 +0000
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUBI-00000009IpJ-0bMC;
	Tue, 01 Dec 2026 20:10:29 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uCRffvhU1N8OKtTC8a/MiKMoPzeYlrWHXEOJeL0RUPyeZvRFr70Xv8iolBUDJUupiWDJJmzZnCZr58d0l7fcgXQyURn/0x7zITLeBibhQOzuAIm1supuCm0VmyuYR1Eaih/dveafD6WbbBXn/sCZicY2OyFHeWyxbCeClONND/lW1UfKBtLMpK4163q3/ujVySl3EBZNk/i+Slwn9n079Viz2vEYXDjinZ6ZFfvLJotvXOBEZshqq8Jc7b0aHxFBcVyvdrFv1jpGh4wr5TXfSnP2ysWo5TQ73i+u/2Mo4Tifo2Na799C/cR0lYwUmpKzr5LrGugeM0XpYlPGmYAE8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GPqmynLohwWFjTl4NM/D2msYI6hU94kzuB2wLUnW9e4=;
 b=mUqsCYt+6B5HumU05GT3Pv3e1NAwloSfCO7OgDYd/pnC+NRriS01XUSm7aL9jdRkU+n3p7UfsunstEvJaMOtdNpd5olBqDzD0TNAfARELR9bj6upOS/ppWpsICoXRpv73SDIliNsu8jmTzQoGGsFk2tlSlsX2ENTFRSvjPDjkTn+gv4mfz4vGdgvdopviMSPhs8cxkyZZRKYvpFJYtxEzzoJ9HzMylMNte9GDwp9CrUoFDNJdQdzWwiTadQs1SXRgyRkNLM+nFNeINAV+mbJ0rzu0eIY2X+FHQBLehNNGuaxYal5/q7p7NQY0tdIhdwPMojgCNdFfd4QtWHbIca0dg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GPqmynLohwWFjTl4NM/D2msYI6hU94kzuB2wLUnW9e4=;
 b=rJB67M25O0i/VZbXrE7l0yyx0DeGRYGx9o7lTQCAunX5PC7xlFG2FsXXCKVnWy+uX8/G1S4zm9tAbO5vMVBRwMDjkUhhCkFlxi9cdr+SzlVm27Isp+E6mgXMDtVA1f9kdLdh+iOfpLPEHmpfivyHCBT39wVAq7lle7rA9iXaL4f1UT1IkJzJNV/wqHsOGxlDFPYpIuLL4TNPPuhPHKAGhS4rr/F53qaQb4oAFeHU721RJYAxMMtCWyR6Z5WOXZh4XHjoil/0mXp17oET8s7ryq4a/Hg/R0eUAGOgAtvECI2h2q3hcKGOXYZ3Ny3S00L8pSb++ypeEymg/pIVi5mR4A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA1PR04MB10555.eurprd04.prod.outlook.com (2603:10a6:102:48d::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 20:10:22 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 20:10:22 +0000
Date: Tue, 1 Dec 2026 14:10:16 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: arina.kharlamova@mbzuai.ac.ae
Cc: Sean Wang <sean.wang@mediatek.com>, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	zhangqilong <zhangqilong3@huawei.com>, dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dmaengine: mediatek: mtk-uart-apdma: Fix runtime PM
 usage count
Message-ID: <aw8pqBmUlc2nFeDV@SMW015318>
References: <20261201-s2p-c03-v1-1-1db0d74a538c@mbzuai.ac.ae>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-s2p-c03-v1-1-1db0d74a538c@mbzuai.ac.ae>
X-ClientProxiedBy: CPAP307CA0002.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:3::6)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA1PR04MB10555:EE_
X-MS-Office365-Filtering-Correlation-Id: 4eff6e3f-3aec-46b4-a164-08df4fe7215e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|366016|376014|7416014|23010399003|1800799024|6133799003|22082099003|18002099003|11063799006|5023799004|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261102123227099003|261021123027099003|261022105027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: 6ViYDN370c8L4gpHn/PL1JDLrHBEhnGR/Vby8NEF+t3R84dmhsvnBh+5i7k9SWAfDWj5zd9Xp6D/YVzLFzqF1XS4nUsZPMD0kjq5SYiEyG8R/UWasDMbpIdJkkhRLKxy7+eIsqfltPPu8eXchKHNn7gEiUOHp9Bhwh5xFPWYWmhgDjl0oxcO5xb+Csb0ElBGMZdvcAuo56rAO1BPYq9yjSuzAnMWYx4TMQvyPvDJ84om5zxI5VryZPYeOzMWx1a48vAD0S8osUhSJlF5eE/PHVK0bf+ete5S44Di4wCl9z5n6ZB7TKaN33l4eBfvdTzBxF0UmLMv+9U30xoTUSXBw6FnfoTMKU2RKkQ8/TORn6kCbgjmSiL3o9d1hkps6L/HRtuRkf91OiWVQAyqk0x2t7oxRR8Eru1/3r9ZRqeRvdt63v4ktFXertqE/8tovBsps2toVOEh3x+fiycWgCa3lpJ9oa0MZG7oEvHsgKZXPj6UOUUCrWqkOMmNju6wE1PNOomuGHZ6KpFfZvfbhhucxZ+NaWeNjCjQ6ZbS/chNJbTEj2/H2KEKGCmuOEKdaX86k8KcvcmFe522FwwC3eQfrwXkaMjNKYPm+r/3zySNiogpsZCaKDHoaRxyiTPZ4OXSXhqukwH1msSO8BVtrY3jz75bJHBWbQg4i+3E7UaUySE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(376014)(7416014)(23010399003)(1800799024)(6133799003)(22082099003)(18002099003)(11063799006)(5023799004)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261102123227099003)(261021123027099003)(261022105027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?WqFol4ZbQuhOKdrhGqCUH11sr/nyZyOg8bHap37YKtViMCtUhwmZcGkIdxBw?=
 =?us-ascii?Q?zmJQ7XCxc+gOgKRQB5RZt7/WxGxjc5Hi7WBIHeQz8PEYSi3moZrpbYhvNYd/?=
 =?us-ascii?Q?Xj4vsa90C6oGAW9MWB1IOMfctaJCw1IQ3cOp0jiUS8zVv9sYd+fQi9lnNjAP?=
 =?us-ascii?Q?Xva5sSZZlsTa0VPqjAXCpN/ZkewnLYFUuivO+oFC6Ydwx4Z85GnMB25GVKmy?=
 =?us-ascii?Q?CRbFGv8IqZ3dMQnM8LFxp5vlVDbY3PQ9KK0PYhZmIe+E6TmXD+EsBEtSFJV4?=
 =?us-ascii?Q?3A3Ryi2Vn0j+PvCztQ0iH5q2QSBDYW4rLe9X6QPpvGOv5tPPX4eS/HusIX6X?=
 =?us-ascii?Q?znk1jUWr/LrQ1o5h6Ms/QAUnrBhHlNDPUXEelnB0hnE5rICOvRdajKtWJon1?=
 =?us-ascii?Q?S2kWbHtk0HatWIXN0ia1Yad6vWGWZP2xAI5WHD37faefIJEf5zTA5E+Mx/7m?=
 =?us-ascii?Q?hAFU3huVB7QOgTP2TffrdHYM2pW4YmwbELd9s0ki3+A4k/UM7at3k14DHIFI?=
 =?us-ascii?Q?Y+XUaOcWj5Jtx1SJCst50XtQUqCoGeQOepGKUwYApZh165iEKydH0sgMxcq2?=
 =?us-ascii?Q?VwgjVEnBLqmqlw3opp7qI3y+Ht6KIpU7couSgc42hkwON2UllNG+gErZfjIr?=
 =?us-ascii?Q?QBvEOEW6giRvHzAIs/8Cq9flftxckFh1XyKkXk0l2kBhRPGjQfwWkQl6X2Uo?=
 =?us-ascii?Q?wrnRBjtTrg+A803/FA1qbzufs5yp6s6zm2fMSwouTWUgfZ2LMYunAA6DlKre?=
 =?us-ascii?Q?XDA8ZK1e2eII7+Hpn2LDhKGmaDfHVvicL/hL3WpknxiTxGL4TE4a7zyeMbPd?=
 =?us-ascii?Q?pmrqobC64eQnXXsrJkly5DfSuqTAQN8SlNTbm7n2Ki9zlQxpqslIL/8k4k1y?=
 =?us-ascii?Q?OjZa7ieQUkbWrUHxfqTveXpC7/CHCCnnL88Nk/6AtNcK47fjaoY7De4XZabT?=
 =?us-ascii?Q?WmaPHAAJ/sXq2CnMfrC1BfsYOM8sHswcgsB9S6pluvdcVXm2hNfn4qEdTjTN?=
 =?us-ascii?Q?c9G2+YBuv8uqJG3dStasZWdJmDbAiv2CRsBp/7FIV/8lDdYiSgBDfkm2/b8k?=
 =?us-ascii?Q?IUd0CFMBYjh9QGAnS8gGiamtYpCqID/md8mbIxwqsUtED8RLG2BWvoscC9ED?=
 =?us-ascii?Q?EAdN6hA8Y+kvvHoWoj2oJInyNZKrHtn3kwVbD8RTtXpoil5K22U2Qf+ddIe3?=
 =?us-ascii?Q?Pzu16/cuWa09exwYO725JVcG+lgZDC9QXd8faQs5qa4JmOcNV+Pzxvt6Bf4U?=
 =?us-ascii?Q?6HfvIwiphzhuwDit35+YJyRVzA7zfGxs+VY3TxlKER5Lhh0YqRY5iSe5jxnC?=
 =?us-ascii?Q?z+8+VsEWzayYO3GU2DO431XrzmX0ArreqVhEnowMPc3tfIc9tkuosd2y21Xa?=
 =?us-ascii?Q?RKt9zUlCSbnmSvlXs7rW/GQ1r0CxSYfPMnVjPCVpQZsHfBFMnrEHoYs4sy6Y?=
 =?us-ascii?Q?4ItRM6rwH/NVTMq0klZDQgh+Ot2yL+4VFsk2o9E/eJEHopTBFH4cRa4AGJ4N?=
 =?us-ascii?Q?DDBX5eI1xUfoyriP91d7fm8ZFlzsIFQAAnd966FmSnT/8E2O711F7NILiQdd?=
 =?us-ascii?Q?JiX70YNBopNZhWUL3blpmnHjoUqa/K1MvD9gPTSYjUaTNfUxnhEMqsS8PHoa?=
 =?us-ascii?Q?zI3nVTjQPNNvqcGLxQBC5K489SVdFusrxTQgBAQ3KUAbwr+Zec2riZw4egsT?=
 =?us-ascii?Q?swfhjC2CF0Ba71UeIj+OzQ7KHpSSolr/nqFZL7ZpwPUhkpPB3+WvfCy6ZZG+?=
 =?us-ascii?Q?3Y5AXFk85coPNf1tpBN96HqR1VvM7uFUmfJrHd0k0pts8OcONxxY?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4eff6e3f-3aec-46b4-a164-08df4fe7215e
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:10:22.7946
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KuoUZ8KVezK+RtuClqMn6ib3p6vX3/Mslzy8YMlQcNAT6JprXSANu9xYz8GrEUrqnzD+BhMZImQ5bU4KOpJ9KhHxEN5LHG+e2H7Hn1IIyT7C2nxtscYdnixItAR9U9k7
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB10555
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_121028_221041_2849CE4D 
X-CRM114-Status: GOOD (  23.45  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 02:55:28AM +0400, Arina Kharlamova via B4 Relay wrote:
> [You don't often get email from devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>
> Commit 545b2baac89b ("dmaengine: mediatek:Fix PM usage reference leak
> of mtk_uart_apdma_alloc_chan_resources") switched
> mtk_uart_apdma_alloc_chan_resources() to pm_runtime_resume_and_get()
> and added an err_pm label. It left two problems behind.
>
> The pm_runtime_put_noidle() on the resume error path was kept, but
> pm_runtime_resume_and_get() already drops the usage count when it
> fails, so the count is dropped twice.
>
> The success path falls through into err_pm, so the function drops the
> reference it has just taken. mtk_uart_apdma_free_chan_resources() then
> calls pm_runtime_put_sync() on a count that is already zero.
>
> Return the error directly when the resume fails, and return 0 before
> err_pm on success.
>
> Fixes: 545b2baac89b ("dmaengine: mediatek:Fix PM usage reference leak of mtk_uart_apdma_alloc_chan_resources")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> Found by checks derived from the spec2patch kernel API specifications,
> with the help of an AI coding assistant (Claude); I reviewed the
> analysis and the fix.
> ---
>  drivers/dma/mediatek/mtk-uart-apdma.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/dma/mediatek/mtk-uart-apdma.c b/drivers/dma/mediatek/mtk-uart-apdma.c
> index bf242c4c262f..d59a07ab1aae 100644
> --- a/drivers/dma/mediatek/mtk-uart-apdma.c
> +++ b/drivers/dma/mediatek/mtk-uart-apdma.c
> @@ -274,10 +274,8 @@ static int mtk_uart_apdma_alloc_chan_resources(struct dma_chan *chan)
>         int ret;
>
>         ret = pm_runtime_resume_and_get(mtkd->ddev.dev);
> -       if (ret < 0) {
> -               pm_runtime_put_noidle(chan->device->dev);
> +       if (ret < 0)
>                 return ret;
> -       }
>
>         mtk_uart_apdma_write(c, VFF_ADDR, 0);
>         mtk_uart_apdma_write(c, VFF_THRE, 0);
> @@ -300,6 +298,8 @@ static int mtk_uart_apdma_alloc_chan_resources(struct dma_chan *chan)
>         if (mtkd->support_ext_addr)
>                 mtk_uart_apdma_write(c, VFF_ADDR2, VFF_ADDR2_CLR_B);
>
> +       return 0;
> +
>  err_pm:
>         pm_runtime_put_noidle(mtkd->ddev.dev);
>         return ret;
>
> ---
> base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
> change-id: 20261129-s2p-c03-aa7e4bb16aa9
>
> Best regards,
> --
> Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>
>

