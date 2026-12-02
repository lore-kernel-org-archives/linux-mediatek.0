Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A23606A31A
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 06:46:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H+Pdu4/v;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Gvs8+K4U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4VO/+FPeLnHtr+9cm5uqvrJfibWBwIi2D8WiU+YtskU=; b=H+Pdu4/vgxMcmY
	MaVmEy3mgzR5ORA6lBC5PysPpEjch2dhpb3qoL/lxaZ+/fOQYiAXzmhrwBoZjx0GDn7cwbppQjeEY
	AncsJpJqA3F18CsMngh1pmzLRQc0SbQPDMz1dR+uFD7kfDZPA5cItPT3hSjEw/bV3/4LE3cf4p+Hz
	N8ikEhcTRsb85a3ljCrEWwDHJXicKhAlEJ/K357kv+NW2/VsVCNVSY3dBwY7K+MwyR62YahoGx8vP
	SaAjXbDG4ILbyjDi5qL+Ahu5JHx6RuthEPCinBD5M4ekGnv9gZUtUaQoCQZ/lKSa6LI7qQ8ZDH3FL
	Fr5niNqUpgheKcYe9Nkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYe6g-0000000ARHL-0aNi;
	Wed, 02 Dec 2026 06:46:22 +0000
Received: from m16.mail.163.com ([117.135.210.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYe6c-0000000ARFk-3NPW;
	Wed, 02 Dec 2026 06:46:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=4V
	O/+FPeLnHtr+9cm5uqvrJfibWBwIi2D8WiU+YtskU=; b=Gvs8+K4USZtf7n108m
	2Md0G9jqxsaItV1ehWhKb9Tifi+DJS06n2MP/MGnUSHShhUl4ndAZJrzS6G5/s2l
	F22YdmfDyseVIXDb6983uNfQwIoYo1twNV3dmM71JmwEFlaBlHy+aM/0EOqlsZjZ
	Alp58SKibPASP77jdEGY5X4WY=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgD333umvg9rAA_FIQ--.38876S2;
	Wed, 02 Dec 2026 14:45:59 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Sean Wang <sean.wang@mediatek.com>,
	Vinod Koul <vkoul@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>,
	Frank Li <Frank.li@oss.nxp.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 2/2] dmaengine: mediatek: mtk-cqdma: read residue under locks in tx_status
Date: Wed,  2 Dec 2026 14:45:37 +0800
Message-ID: <20261202064537.1605363-2-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202064537.1605363-1-zihengw03@163.com>
References: <20261202064537.1605363-1-zihengw03@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PCgvCgD333umvg9rAA_FIQ--.38876S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CrW5ZF47GFyUZF4DAFyUGFg_yoW8Aw43p3
	4UK3y5CryjqF1xXF4kK3WjqFW5A3sagrWY93y3Zwn3Cr45Ary5Zr1Sk3yjgF12y3s2qFyk
	tF17tF9xCw4jyaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jGlk3UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7Qd3x2sPvqd5iQAA3X
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_224619_283805_922CFC1A 
X-CRM114-Status: GOOD (  10.74  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mtk_cqdma_tx_status() looks up the active descriptor while holding
cvc->pc->lock and cvc->vc.lock, then drops both locks before reading
to_cqdma_vdesc(vd)->residue.

Once the locks are released, mtk_cqdma_tasklet_cb() and vchan_complete()
(or mtk_cqdma_terminate_all()) can concurrently update residue or free
the descriptor, causing a use-after-free when reading cvd->residue.

Read cvd->residue before releasing cvc->vc.lock and cvc->pc->lock.

Found by LLM-assisted static analysis and compile-tested on x86_64.

Fixes: b1f01e48df5a ("dmaengine: mediatek: Add MediaTek Command-Queue DMA controller for MT6765 SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v2 -> v3:
- Split out from the lookup fix into a separate patch (Frank Li).

v2: https://lore.kernel.org/r/20261130134245.1412154-1-zihengw03@163.com
v1: https://lore.kernel.org/r/20261130103317.1383850-1-zihengw03@163.com

 drivers/dma/mediatek/mtk-cqdma.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/mediatek/mtk-cqdma.c b/drivers/dma/mediatek/mtk-cqdma.c
index 758452c5d..1b4fb373f 100644
--- a/drivers/dma/mediatek/mtk-cqdma.c
+++ b/drivers/dma/mediatek/mtk-cqdma.c
@@ -451,13 +451,12 @@ static enum dma_status mtk_cqdma_tx_status(struct dma_chan *c,
 	spin_lock_irqsave(&cvc->pc->lock, flags);
 	spin_lock(&cvc->vc.lock);
 	vd = mtk_cqdma_find_active_desc(c, cookie);
-	spin_unlock(&cvc->vc.lock);
-	spin_unlock_irqrestore(&cvc->pc->lock, flags);
-
 	if (vd) {
 		cvd = to_cqdma_vdesc(vd);
 		bytes = cvd->residue;
 	}
+	spin_unlock(&cvc->vc.lock);
+	spin_unlock_irqrestore(&cvc->pc->lock, flags);
 
 	dma_set_residue(txstate, bytes);
 
-- 
2.43.0


