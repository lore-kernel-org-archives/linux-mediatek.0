Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9ECB606A31A
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 06:45:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nfEe2a0i;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SmHBwZq8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XAeRMXneTpKy9L/FwnWyWTiNqakS93sb5762CC+BOwY=; b=nfEe2a0iH5PGPt
	NJBXtranuJCgTS4+HGgOPIE5WFFoQWsp744Q4o9NTiL9xSkZd9RUDEngSPK/BJsDgCh+hJDJjsDmW
	0IF/R+2YZ7BsjpMJ2dyqTiJFVNWGLCOyqWTm93Ef5GyRscnT7etT5baZNlrezckc0Tg5UAm1QjWVZ
	IgJlrtJD/dbvS+2QH7ZS9w6WBZ3UaKHkk6hdMgye9+cr6IMGsdqH+LlsTYH2GL3ZV60WHV2OoHH79
	6gS2KZuQwSjsvn9XuM7Vaxq08IKZnaK6NCS9Oci1NfWBkGAT+ATIA2kx9VlWKCPZVlDolNSyGNqdf
	zVCkMMqXH5o8cJsfMM6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYe64-0000000AR5W-2V0k;
	Wed, 02 Dec 2026 06:45:44 +0000
Received: from m16.mail.163.com ([220.197.31.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYe61-0000000AR44-1X72;
	Wed, 02 Dec 2026 06:45:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=XA
	eRMXneTpKy9L/FwnWyWTiNqakS93sb5762CC+BOwY=; b=SmHBwZq8AtCTQFRaV7
	qr7xf680UzpqiyLA+t3hOFioaxeohKNlH19aTP2CBWJLpmyL5mCs4j1YDD38W4vQ
	Wg2c3H8rBqvwswkuUl3Om4x4zDMzyMDi6sK/b4ZVSV9Xw9jFcd2nqFA0ffbPa02t
	0OTMdtmjOoImxWMtnOxTykCDs=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wDXP9iAvg9rI6nUMg--.17351S2;
	Wed, 02 Dec 2026 14:45:21 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Sean Wang <sean.wang@mediatek.com>,
	Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] dmaengine: mediatek: mtk-cqdma: fix list entry type, channel check, and locking in tx_status
Date: Wed,  2 Dec 2026 14:45:17 +0800
Message-ID: <20261202064517.1605347-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <aw8raE-BcEerThlO@SMW015318>
References: <20261130134245.1412154-1-zihengw03@163.com> <aw8raE-BcEerThlO@SMW015318>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDXP9iAvg9rI6nUMg--.17351S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zr1kWF1DAF48Zw1fWr4rKrg_yoW8Jw45p3
	98tr1Utay8trs7ur4DGr4jqrWftay5JFZ8Jw4ruF13CrZ8Zryrur17CFWY9FyxK3Z3Arnx
	Aa1jq3sxA3WDC3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jIGQfUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7gFuvmsPvoFtpQAA3s
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_224541_826426_A5C4A43D 
X-CRM114-Status: GOOD (  13.31  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Frank,

On Tue, Dec 01, 2026 at 02:17:44PM -0600, Frank Li wrote:
> On Mon, Nov 30, 2026 at 09:42:45PM +0800, Ziheng Wei wrote:
> > mtk_cqdma_issue_vchan_pending() links active descriptors onto pc->queue
> > via struct mtk_cqdma_vdesc::node, whereas mtk_cqdma_find_active_desc()
> > walks pc->queue using struct virt_dma_desc::node.
>
> how it work previously?

It was silently masked in normal use:
1) mtk_cqdma_tx_status() returns early when ret == DMA_COMPLETE or
   txstate == NULL, which covers most DMA_MEMCPY callers.
2) Even when it does walk pc->queue, the shifted vd pointer makes
   vd->tx.cookie read an unrelated field inside struct mtk_cqdma_vdesc,
   so the cookie check almost always fails. mtk_cqdma_find_active_desc()
   then returns NULL and mtk_cqdma_tx_status() silently reports residue
   as 0 without crashing. The slab-out-of-bounds read on cvd->residue
   only triggers if that misread field happens to equal cookie.

> > +	if (vd) {
> > +		cvd = to_cqdma_vdesc(vd);
> > +		bytes = cvd->residue;
> > +	}
> > +	spin_unlock(&cvc->vc.lock);
> > +	spin_unlock_irqrestore(&cvc->pc->lock, flags);
>
> Use two patches to fix it. one patch only fix one problem.

Makes sense. I will split the pc->queue lookup fix and the locking fix
into two separate patches and send v3 shortly.

Thanks,
Ziheng


