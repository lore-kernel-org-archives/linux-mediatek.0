Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C80D0606A322
	for <linux-mediatek@archiver.kernel.org>; Fri,  4 Dec 2026 09:12:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MCdQti8l;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Q1cd0w0D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=paRBfxM7Ls1BN3vx/G/+r7VjYl7s8nAH84beT/w2qwo=; b=MCdQti8lvrEc/xoIDD8BubyYMD
	slhzWiFJoaQlw1vUQeWqtQtjexkNH6wpTDM2CGE7XAU/oxuER/drqGtYgQc9n8lItfb7dIH6CB5oK
	Ujhs+uljFoDxEjogeZwwdKVpYl7YuvkjUjI8trlZfzT3iyi/ZB3q8nehzo3+p69+qrK9Khj3ishCc
	qSU5ErBjs7uX3w82k8QljPEIOG52DyTUEnT+1ERJsxvLqN+GvKgQcOgKlMzUVQ1EEdoBNcBMzf6Vk
	ftGFyrXElVsoquJo8WnkCI+G1VTwxRpzKLMt/TqHZLOXDf+47GG3Ri7LKh+rWBfGT4K9aAZ5nJJdN
	j8natwKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPKo-0000000HJ88-1yEB;
	Fri, 04 Dec 2026 09:12:06 +0000
Received: from m16.mail.163.com ([220.197.31.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPKl-0000000HJ5g-29td;
	Fri, 04 Dec 2026 09:12:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=pa
	RBfxM7Ls1BN3vx/G/+r7VjYl7s8nAH84beT/w2qwo=; b=Q1cd0w0DbNRmvcyIdc
	/1eWuczSdq29uXcwYb5Wf1g/3q7KRvpACbbJJ9vVxZlYeHUbiK3PcAsXEWwD0wCj
	74p7l3dOP6HRyPfGdbXRwQgxw55y5sP9lPZpeo0IiWH+URwE2LZpNfHv5/yUBuk9
	1KVL0xNeFE/fAAMM5H4/2sHLo=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3P5bHgxJri1kRMg--.27847S2;
	Fri, 04 Dec 2026 17:11:35 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Yong Wu <yong.wu@mediatek.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: stable@vger.kernel.org,
	iommu@lists.linux.dev,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] iommu/mediatek: release frst_avail_smicomm_node on error path
Date: Fri,  4 Dec 2026 17:11:33 +0800
Message-ID: <20261204091133.1768448-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3P5bHgxJri1kRMg--.27847S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ArW7KF1DAw47WF1rtF48Crg_yoW8ArW3pr
	43GFZ0kryUJF4fWa4Iyryj9a4jyrnrAFW7Wa1Fkas7Zrsxt34FywsFgFyFkFnIyFWvyw13
	tw1Ygr97CF1Yyw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jJ5rxUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7ghywmsSg8jbpQAA3a
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_011203_985012_B82F942C 
X-CRM114-Status: UNSURE (   9.63  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In mtk_iommu_mm_dts_parse(), frst_avail_smicomm_node holds an OF node
reference acquired via of_parse_phandle() on the first valid larb
iteration. If any subsequent iteration fails and jumps to err_larbdev_put,
the error path releases data->larb_imu[] devices but never calls
of_node_put(frst_avail_smicomm_node), leaking the OF node reference.

Clear frst_avail_smicomm_node after its normal-path of_node_put() and
call of_node_put(frst_avail_smicomm_node) on the err_larbdev_put path.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 6cde583d5352 ("iommu/mediatek: Improve safety for mediatek,smi property in larb nodes")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/iommu/mtk_iommu.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iommu/mtk_iommu.c b/drivers/iommu/mtk_iommu.c
index e3d471701..0e039593e 100644
--- a/drivers/iommu/mtk_iommu.c
+++ b/drivers/iommu/mtk_iommu.c
@@ -1265,6 +1265,7 @@ static int mtk_iommu_mm_dts_parse(struct device *dev, struct component_match **m
 
 	pcommdev = of_find_device_by_node(frst_avail_smicomm_node);
 	of_node_put(frst_avail_smicomm_node);
+	frst_avail_smicomm_node = NULL;
 	if (!pcommdev) {
 		ret = -ENODEV;
 		goto err_larbdev_put;
@@ -1282,6 +1283,7 @@ static int mtk_iommu_mm_dts_parse(struct device *dev, struct component_match **m
 	return 0;
 
 err_larbdev_put:
+	of_node_put(frst_avail_smicomm_node);
 	/* id mapping may not be linear, loop the whole array */
 	for (i = 0; i < MTK_LARB_NR_MAX; i++)
 		put_device(data->larb_imu[i].dev);

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0


