Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85CCA606A32D
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 20:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eZQ4Gt6k;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=L27np150
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rfVkWQcxHBSrFW7eo2RpJ7lvswb1j0S2xygc5cc7KiY=; b=eZQ4Gt6khlScvfDufJ2byQJDJR
	za0nn3JRQAwsAbp2wv6ZyZQ/sPfrM+ql1O0WK62nB28Iwlsawdo8ypHVpDCahUqOS+OR4l7KumZs4
	9PPx983BY8W1oEOBkzcXDKov6Yv7P6oI19JOE/f06LGfhgNsGrIu94x33q2NUIxQOdiqcoF3SHv52
	8vQVvS/TiWW6uSw+r0GeBo0J+QoQqcEAIuULPwbI9FZd8coGfVyR3MvqfXPOQut8lMM6nZ03Vlz9c
	d4jVPYd25JYsNk7VfQ9ePwCL/LvnPkFFgws+PSPlvwlp3rGwy/r6yQ8TD/hf6P97MAcrU0/KdVAw+
	f82+2RGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUIi-00000009LYw-09Ww;
	Tue, 01 Dec 2026 20:18:08 +0000
Received: from mail-northeuropeazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c200::3] helo=DU2PR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUIf-00000009LYN-0WWj;
	Tue, 01 Dec 2026 20:18:06 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WlFSmlRp7PONEmChkr2JGOykQN7vDDkHEnECtFv2ct4/PYh36GlxkwD4SPX/ysTjhfgk0APDi4tmRohcIjefobAQqAOqC/dNzFesdoRoIF1hN2MXB664ZHAzwMa8x+fIey6GSaYi7xob/pk7H3euxjTmfAB18xZ5h0pMshuI9v97QXmJH3iIbrvv+1qRfEpIxa1qLB+KdVokvBUVPd/U5VauGrKezYgqtgdaxOypR/WKnJY1m/CwxstnOSkS859XnZFUDqY+Ed9CQ4qbNT/qQSiM4fy5tlKh++S6k/2fXBR1H6yP7tOmnTD4tfRvzRNDDxfHDbJryoZQyLXLOfa9pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rfVkWQcxHBSrFW7eo2RpJ7lvswb1j0S2xygc5cc7KiY=;
 b=eZ6slg8/EvlmATQpoq7rVy4U1JUjk+5Up5n82QVca6h0FdgY66ZFndNWSjKJ1DPfv487155ZJedadL//m5GYcASLNOzQGP1pIMkfEkmXabAk4jJIdQZ9bC+aGEU0HcA6M0dB4I5LpjoZBkiLNBnJvqmur8yqw/k37thZ+sUFkjM8Lbc/Uw3Xo7C9dyQfCQCFrawFIhrstExoDdDFMQAuklV0Ebwr0cBprzET41Igs9l9JKuwfNPRIvd0+PC8GMsmVvWjLffK1y3GZltkH9FbnRWwkq7i42td6o7bqkxRZ+VFYz7pFIgz5GiagIUdx/KlmoFCUYtzYKKYYZ1SM9a13A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rfVkWQcxHBSrFW7eo2RpJ7lvswb1j0S2xygc5cc7KiY=;
 b=L27np1505VrAVBcVgU8Em3tYbV+SNjFM4k111VrmE5e6flDjxAnuPzHo5Ep0Nc3rm2PeKlAU6eAhNwnfJE61WSRiDVUnJURCCKOtQML+P2GJVOTCO1XN0LjmvJFqyhOmIjxqCXAj0AS+0jBTupSEmVKdZ+y3UEKc74n3c4oA/KEnH27jMv5O3+soMw4iAuUkDbF7XNT9rm8ju3Mm8jMN7XCyZ8CbPPTSzZK+CK38i1E2Izn4Ce4XbWHldwn2CP4N5pwUEjU14XQql39A5f5OzRoMnYipUDs2MSnuvhvi3bXkcJzrreAi2jBYcVeW0WQPPGxG1My3fK4RCyW9ERYTkA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS5PR04MB11322.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 1 Dec
 2026 20:17:54 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 20:17:53 +0000
Date: Tue, 1 Dec 2026 14:17:44 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Ziheng Wei <zihengw03@163.com>
Cc: Sean Wang <sean.wang@mediatek.com>, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] dmaengine: mediatek: mtk-cqdma: fix list entry type,
 channel check, and locking in tx_status
Message-ID: <aw8raE-BcEerThlO@SMW015318>
References: <20261130134245.1412154-1-zihengw03@163.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130134245.1412154-1-zihengw03@163.com>
X-ClientProxiedBy: PH8P221CA0032.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:346::12) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS5PR04MB11322:EE_
X-MS-PublicTrafficType: Email
client-request-id: 51ae6855-a6ae-42a3-8d2e-1d43d7672115
request-id: b7780b85-44cf-47e3-8b99-08df4fe82e3d
X-MS-Office365-Filtering-Correlation-Id: b7780b85-44cf-47e3-8b99-08df4fe82e3d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|19092799006|7416014|376014|56012099006|10067099003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|261009223027099003|11063799006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: mz5qKY4+BLE9k4jVq+9MnUwJCsJNOXGlsaj1oTGORqJIshvcd+byKTmZMV+nXI44EKNWCqJ3KLnwSEQhFkIXCLfRRq3kZ9pq96Y5xLaxB8jrO4KrP+EHwq2IQaCELbIVfT6yGvRnuWoejw+f7omIXpqhnLOHQw99ghFuQYl+nTjYP44gJoSzXsiOwzhWZiwPIH5GJUxdnghAB+DYo7YJCD1o1UwHYPjk4ywJxUrG78KAQQdw+CCo8hKv9R5JLJNTRjpGQGkLesSYqxwGoGHOVG/cmUQHZN/L62pYgMXJ4qstHpeH5iqWTs5TBP9bnNUmXUtCU4raBhGV77gRDdeB8oErkbTaMLsPR0vUEhKlMm2DXWNnwtiifkY2k9WNVnxQVeFzrAg2+f8bOHpMskhdvQ29OGzrZEF47uODH77bVBzUvFdN2AkR7opPLgdlZDqQTXghQzYa74XADjCKPhNDjsNel9PoitveZ26iKtyR/RIl1pQ0tBVfkN+7xzdWiCNHhcLsQZmbGrpyZNQh+6QW5Q/ksWgY9mvSPrkIrS/IwzPgj/CvAeugbYB99WB+onJyZd8lqTFZLw975alZsaz8Ri8d47tFKO0JwXvXx6QoOdV/vX22rULYcBn1EabJJxIoAQWied4XhjdIBcnLob1ZIMIydCI9LSqI3MLSCt0mvmA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(19092799006)(7416014)(376014)(56012099006)(10067099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(261009223027099003)(11063799006)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2DbEwtm301FYjqcXYGNyfh0+kYL2DY8YZWoRbdmuJ6SR9WOOlLtjA0Rk8yOO?=
 =?us-ascii?Q?gVrpIRDBSzekyXPwdTpX3XXsmjmbE/J16yQQ4d84CghE8CNYbjkH/5ECB/oc?=
 =?us-ascii?Q?4vx+Axb27Yx87GUwzxkJxLy1wIYEcN4dzAsVy1dohcojobEZTHwrAuNZzO3R?=
 =?us-ascii?Q?WwAAlo3IpaXpyrdBIXS4yYRTlBMmIXpgb+y/x2ivBfGZUMPgi7pmOd4GSUBE?=
 =?us-ascii?Q?nYdzLFuw2JoxrvMChFuJbTpsUr+8PK0XqeVIoZdDCvPsULEpZUnAiEdwJtpH?=
 =?us-ascii?Q?EwxyUQoHah07nl2LwcKrr9HNUWrf/tOzg9XRiVJYi+mLJ47e/psxHf5TaTFI?=
 =?us-ascii?Q?nLnlVhMHFULPtVETFdXDEuwPBIOvw+RXopAGOfgx0nb7XSsvr/np7ObZpvat?=
 =?us-ascii?Q?Hmld49IuNdGdFje12OGC5D7E2KOObc+/hvuA9tCCvZSe9Jv9C3zi3ZgIvM4b?=
 =?us-ascii?Q?jwnPjClGoxq1av+yRenoZlKhbIWF6oSwmmyNB/vnxqEe52OnkZGy6cPaOG+n?=
 =?us-ascii?Q?MjULBl3AhhZs5a6SzuYtgGkVDbBsQEjcIBAhOGuGCOJyCQuhyZsm8HeiI1l8?=
 =?us-ascii?Q?48F5JyWmrsrK9ylejZHdGVVq2lkVqpMlvH+km00zJFdfKL5aD5/o5zguMaz8?=
 =?us-ascii?Q?THo6XK8MNVcfw+l6OvAdgzlQwH2g922i9OxQ8F0w8ZsZL5k1pq5uuqabFPV1?=
 =?us-ascii?Q?T4VVA2Ba12QGI85218dKi6wUAa8yt/KsCnqK3j35ihLWcOC0A+/WrhoxOSgY?=
 =?us-ascii?Q?Mn8PfqLJVVJlMk4zFGxuDduo+flr5qBnXtXXraPNVAvW2rMZzLBDmR5DiJUN?=
 =?us-ascii?Q?+77M9aSQjFnXqNV7aTyVx/TW82lf/hF6JSx2GMvZxkw7Z6cKw3OXxwNpXg7m?=
 =?us-ascii?Q?slVlyI15HTQOgQP8pmorWCwelLt4TSQQPHSsssUzTGBdDycI53lujS0Sn2rM?=
 =?us-ascii?Q?/oazKEsBDFNrQj36U4INdisiSbXuyH0olAtfnp94vkI38jEPtYBoo9QEcLdb?=
 =?us-ascii?Q?2Lu1XrEwSHXYIIMbZzaGxPwxmmk+rPtnh5JIA8zXauTGtWmyAAyCw6Pqr767?=
 =?us-ascii?Q?hSnIqVJseSWwg4tMCR1BQt0DUWtewa5mZXNiKaeXKqYXAg2TO+zGUqy4nJeg?=
 =?us-ascii?Q?Zu027VNn6l+jA8sMGLJvYI6QowcBREmcCsqXoLHRh8VJy/fdW9ztIo4BCBbX?=
 =?us-ascii?Q?9pxE7RIZ1Z1PHwoEznMuGmFERgst0pENM1qxLNTDilx3sYWtaS5c0J1Jw1LW?=
 =?us-ascii?Q?UJFP+sRvI9pyHOgvkJNHEpzn5QMXjSThfVjLF1SJarjMqdslW+4z+eRUZprI?=
 =?us-ascii?Q?ET/jfRGoVQ9XqWjNcvorYq14O25xmYTRhtT41OsUV8IvZBfr07K0OdIpUbch?=
 =?us-ascii?Q?JS+QCoHIXVJsK5sH8ILT1jWh5jtUMu93NeZcFdRULMKxf/CBBcbRDRdTHk5L?=
 =?us-ascii?Q?fIhVVFhaO03xK6mai9LTFxiCvyR84V6eOzS5ny/Q/HLIjOjxJwBoZBoI+Jtp?=
 =?us-ascii?Q?DHol7qDDjN5V0djwdq57vWb++5406sQvuh8JrFzBZ0gdFlY1IVwd7n5rkEFd?=
 =?us-ascii?Q?gKsRfhMxkFXGVrX2rOGMsmSl2mCSvmw7lVl41DNSgW7/Q8v0XFdyiCUEbz9T?=
 =?us-ascii?Q?uhCfinccdKMYSvv6KqZia/VOVJJvBAyMHDuWBI3DfGgQ9OFQpxJip23i4i03?=
 =?us-ascii?Q?n+nzCqUJxEAylmmxMc/hfH5EY46sMOO649XoO99/rDGm1sMFpwsxE1TPnBsg?=
 =?us-ascii?Q?1t3CK1Ic5cLnIaYVXIR8d5/sfsHW86bRgeK3JbDKzUivY2/VrGj+?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b7780b85-44cf-47e3-8b99-08df4fe82e3d
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:17:53.8798
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LN15iKTvJz7UFRtQiIm1kXPIOZAtUESkPU7tXatJmbE+A7GVUGc0clI4G/dORUD4WjS/HHqugQHbGEGT4qdy0I++mCrX1OBPjI1vgzwwaM86XhnrD9vReIFJqvNsjBWo
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS5PR04MB11322
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_121805_197506_C9FE2195 
X-CRM114-Status: GOOD (  16.74  )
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

On Mon, Nov 30, 2026 at 09:42:45PM +0800, Ziheng Wei wrote:
> mtk_cqdma_issue_vchan_pending() links active descriptors onto pc->queue via
> struct mtk_cqdma_vdesc::node, but mtk_cqdma_find_active_desc() walks
> pc->queue using struct virt_dma_desc::node. This shifts each recovered
> descriptor pointer so vd->tx.cookie reads the wrong field; if it matches
> cookie, to_cqdma_vdesc(vd)->residue reads past the end of the allocation,
> and otherwise active transfers falsely report zero residue.

how it work previously?

>
> Because multiple virtual channels share pc->queue and maintain independent
> per-channel cookies, matching pc->queue without checking cvd->ch == c can
> also match another virtual channel's descriptor. Finally,
> mtk_cqdma_tx_status() reads cvd->residue after dropping vc.lock and
> pc->lock, racing with tasklet completion and descriptor free.
>
> Walk pc->queue as struct mtk_cqdma_vdesc, check cvd->ch == c, and read
> cvd->residue while holding vc.lock and pc->lock.
>
> Found by LLM-assisted static analysis and runtime-tested in QEMU+KASAN
> (slab-out-of-bounds before the fix; 0 KASAN findings after).
>
> Fixes: b1f01e48df5a ("dmaengine: mediatek: Add MediaTek Command-Queue DMA controller for MT6765 SoC")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>
> ---
> v1 -> v2:
> - Also check cvd->ch == c when scanning the shared pc->queue so active
>   descriptors from other virtual channels with the same cookie are not
>   matched (thanks to Sashiko AI review).
> - Add Cc: stable@vger.kernel.org.
>
> diff --git a/drivers/dma/mediatek/mtk-cqdma.c b/drivers/dma/mediatek/mtk-cqdma.c
> --- a/drivers/dma/mediatek/mtk-cqdma.c
> +++ b/drivers/dma/mediatek/mtk-cqdma.c
> @@ -419,12 +419,12 @@
>  							dma_cookie_t cookie)
>  {
>  	struct mtk_cqdma_vchan *cvc = to_cqdma_vchan(c);
> +	struct mtk_cqdma_vdesc *cvd;
>  	struct virt_dma_desc *vd;
>
> -	list_for_each_entry(vd, &cvc->pc->queue, node)
> -		if (vd->tx.cookie == cookie) {
> -			return vd;
> -		}
> +	list_for_each_entry(cvd, &cvc->pc->queue, node)
> +		if (cvd->ch == c && cvd->vd.tx.cookie == cookie)
> +			return &cvd->vd;
>
>  	list_for_each_entry(vd, &cvc->vc.desc_issued, node)
>  		if (vd->tx.cookie == cookie)
> @@ -451,13 +451,12 @@
>  	spin_lock_irqsave(&cvc->pc->lock, flags);
>  	spin_lock(&cvc->vc.lock);
>  	vd = mtk_cqdma_find_active_desc(c, cookie);
> -	spin_unlock(&cvc->vc.lock);
> -	spin_unlock_irqrestore(&cvc->pc->lock, flags);
> -
>  	if (vd) {
>  		cvd = to_cqdma_vdesc(vd);
>  		bytes = cvd->residue;
>  	}
> +	spin_unlock(&cvc->vc.lock);
> +	spin_unlock_irqrestore(&cvc->pc->lock, flags);

Use two patches to fix it. one patch only fix one problem.

Frank

>
>  	dma_set_residue(txstate, bytes);
>
>
> base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
>

