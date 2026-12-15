Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D88C6606A32E
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 16:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FfgtiBWw;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=eex1Ta2e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pyJb0AkZvS+7+PGagfsGocwBfONiU6rGC4dKpAtQiuo=; b=FfgtiBWwbnDA5dSoOooic139NC
	6WlubYLA30gHH4Cn/ISCNaATkV6w6oIcA3rDPbqXf5OkKAQ3lTRJj4OP4+/n27Pkm6sJv/e0rXBfK
	5ExVbc37uRiPzjstryu+/r9oaK2fAzESWzXxqmZZNk/P+96St20qF9vU33B4Pca92OABvSRC4g6cO
	gMePld9KE2OuFq4GoMO342xk4q79/OhjpNgwKGTOes11VINsmuz77cGhbF7YCSvmkrGL+JmZfTug3
	D3Ve0CY1sPHhPLbrfSyAqwOq78HqF2u7UJzV4jtpodMAS6DDRsERrwfYZElb3Q8HOcFPoV8TqzqHT
	7/3EGchQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUx7-0000000B64S-2YO2;
	Tue, 15 Dec 2026 16:00:33 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUwc-0000000B5oj-2Jij;
	Tue, 15 Dec 2026 16:00:16 +0000
Received: from localhost.localdomain (unknown [58.250.109.66])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71076ef6d;
	Tue, 15 Dec 2026 23:59:55 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Minghsiu Tsai <minghsiu.tsai@mediatek.com>,
	Houlong Wei <houlong.wei@mediatek.com>,
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>,
	Tiffany Lin <tiffany.lin@mediatek.com>,
	Yunfei Dong <yunfei.dong@mediatek.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-media@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH] media: mediatek: vpu: validate IPI id and length in vpu_ipi_handler()
Date: Tue, 15 Dec 2026 23:59:55 +0800
Message-ID: <20261215155955.95845-1-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa27a6e8d8603a1kunmb34798781f28f3
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDT0xJVkNJT0IYGEodHUJCT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJTktVSktCVU1NWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=eex1Ta2eJYbg/FlKXhk6jzIjd22QkI+eQYHHgmAU98ZLWpqoX0lhHL7BJ/diixOajzYC3mo72Gt/2bpvRM17pa0ri+6rTLGGGQrMoP5povtjn4vYJb5of+23sN1dOeSPbR+AxMeCGZUAA+rtpu7HLqj7fdBlCjVDdD3ApI14GIo=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=pyJb0AkZvS+7+PGagfsGocwBfONiU6rGC4dKpAtQiuo=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_080005_149254_5C4BB3F6 
X-CRM114-Status: GOOD (  10.40  )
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In vpu_ipi_handler(), rcv_obj->id is read from VPU DTCM into a signed
s32 variable and checked only against the upper bound (id < IPI_VPU_MAX).
If the VPU firmware writes a value with bit 31 set (negative as s32),
the check passes and ipi_desc[id].handler is indexed out of bounds
before the start of the array, causing an out-of-bounds read and
potentially an indirect function call through out-of-bounds memory.

Additionally, readl(&rcv_obj->len) is passed directly to the registered
IPI handler without verifying that it fits within the local
SHARE_BUF_SIZE buffer.

Use u32 for id and reject messages whose length exceeds sizeof(data).

Fixes: 3003a180ef6b ("[media] VPU: mediatek: support Mediatek VPU")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/media/platform/mediatek/vpu/mtk_vpu.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/mediatek/vpu/mtk_vpu.c b/drivers/media/platform/mediatek/vpu/mtk_vpu.c
index 5db903c28..447236b30 100644
--- a/drivers/media/platform/mediatek/vpu/mtk_vpu.c
+++ b/drivers/media/platform/mediatek/vpu/mtk_vpu.c
@@ -745,18 +745,23 @@ static void vpu_ipi_handler(struct mtk_vpu *vpu)
 	struct share_obj __iomem *rcv_obj = vpu->recv_buf;
 	struct vpu_ipi_desc *ipi_desc = vpu->ipi_desc;
 	unsigned char data[SHARE_BUF_SIZE];
-	s32 id = readl(&rcv_obj->id);
+	u32 id = readl(&rcv_obj->id);
+	u32 len = readl(&rcv_obj->len);
+
+	if (len > sizeof(data)) {
+		dev_err(vpu->dev, "ipi message too long: %u\n", len);
+		return;
+	}
 
 	memcpy_fromio(data, rcv_obj->share_buf, sizeof(data));
 	if (id < IPI_VPU_MAX && ipi_desc[id].handler) {
-		ipi_desc[id].handler(data, readl(&rcv_obj->len),
-				     ipi_desc[id].priv);
+		ipi_desc[id].handler(data, len, ipi_desc[id].priv);
 		if (id > IPI_VPU_INIT) {
 			vpu->ipi_id_ack[id] = true;
 			wake_up(&vpu->ack_wq);
 		}
 	} else {
-		dev_err(vpu->dev, "No such ipi id = %d\n", id);
+		dev_err(vpu->dev, "No such ipi id = %u\n", id);
 	}
 }
 
-- 
2.34.1


