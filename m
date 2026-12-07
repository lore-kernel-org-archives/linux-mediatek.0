Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1BC1606A31F
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 08:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QOcZyB/q;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ef7yxr5s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8e7//YmuW8b3+AZG2LDJ5ZOqdreFoDrTvfGXuRWheI4=; b=QOcZyB/qDc0oJ8iA3gpIlpbw/I
	3nhcRasocnzIQmXcHykmDAW0jpNSkCBwf9ubrCRqrsSIzMYpBcntf1TkP1WNjU6ZO4x3m29WHCo+4
	mF6g4pSSzsUrzwjA3Mob4bAgHtU84T3BAjwl5ixTvk23cF6JEe+oruZPWjlXtEoiSmIItiUVf3C2+
	0v/2TWRtDsTkZ6mZ8UylVbO+ULC3DVna7ND9viEhi+Qqrd4g7XcISogx6UsEIAXA737XnfOwF7IOV
	6K429msomGi9lxGFrfYvCWdBbhmyaj2omiGo5PnvdGOzOTJtMOGuAl48BJJIHLpvpDid1wT4+HLBB
	XphTUZ0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUIM-00000004yXy-1LH0;
	Mon, 07 Dec 2026 08:42:02 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUIK-00000004yWn-0AZu;
	Mon, 07 Dec 2026 08:42:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3439B61909;
	Mon,  7 Dec 2026 08:41:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65A131F00936;
	Mon,  7 Dec 2026 08:41:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796632918;
	bh=8e7//YmuW8b3+AZG2LDJ5ZOqdreFoDrTvfGXuRWheI4=;
	h=From:Date:Subject:To:Cc;
	b=ef7yxr5sd5jx96Ixv9czbq2/MzFB4MW9prRjVkzuMeTX0Wj+fNwlrNAQiiULuCgoW
	 P+0zxORzyCYT1L+cJURe0lKilAOUVauxwH6MIVlluBzTdwXVXXRwlYilosY5k3Ckeb
	 EO7ZOH1/H955x6731C9eirJuxRHn0/pDGNM1KiC3B7KEESNfmGf9LBQXHtrhJUOL01
	 TiouDvctCGOqyItDoMXsM6Vg6P2cwp4cA2n5jtVslS2MurIVkCUyohO5IkwbuUHEB1
	 OBHIszT9Q14KLr8r+8ZPWYx/aEP7EaaPMZgIQ6fwIklAHKefNzFaR/BtIJmTxZ9vxj
	 h/EtnX9uFaFnw==
From: Lorenzo Bianconi <lorenzo@kernel.org>
Date: Mon, 07 Dec 2026 09:41:46 +0100
Subject: [PATCH] wifi: mt76: fix rcu_replace_pointer() usage in
 mt76_npu_deinit()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-mt76-npu-sparse-fix-v1-1-78f204b6d8c1@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf+1AHNpocxXpQtKxnYVpyNgii
 Hcv9B3gHXBtpo5EB5p+ze1dkKjvCPk1l6eyPZAIEiT2EgZetyFyqR/2OjdXXmznW5YcLjJGvUZ
 0hNp0sf2/Tvfz/AEwkOtQZQAAAA==
X-Change-ID: 20261207-mt76-npu-sparse-fix-9c2c04286e56
To: Felix Fietkau <nbd@nbd.name>, Ryder Lee <ryder.lee@mediatek.com>, 
 Shayne Chen <shayne.chen@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-wireless@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, kernel test robot <lkp@intel.com>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
X-Mailer: b4 0.14.3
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rcu_replace_pointer() declares its local temporary with typeof(ptr), so
passing an untyped NULL makes that temporary a void *, while
rcu_dereference_protected() returns a struct airoha_npu * or a
struct airoha_ppe_dev *. This results in the following sparse warnings:

  npu.c:514:15: sparse: incorrect type in initializer
     (different base types)
     expected void *__tmp
     got struct airoha_npu *
  npu.c:519:19: sparse: incorrect type in initializer
     (different base types)
     expected void *__tmp
     got struct airoha_ppe_dev *

Initialize the local pointers to NULL and pass them to
rcu_replace_pointer(), so the temporary is inferred with the correct
pointer type.

Fixes: 7fb554b1b623 ("wifi: mt76: Introduce the NPU generic layer")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261205065756.MAVmJQWB-lkp@intel.com/
Signed-off-by: Lorenzo Bianconi <lorenzo@kernel.org>
---
 drivers/net/wireless/mediatek/mt76/npu.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/npu.c b/drivers/net/wireless/mediatek/mt76/npu.c
index c4c7c0af6321..91f22b2bc441 100644
--- a/drivers/net/wireless/mediatek/mt76/npu.c
+++ b/drivers/net/wireless/mediatek/mt76/npu.c
@@ -506,17 +506,17 @@ EXPORT_SYMBOL_GPL(mt76_npu_init);
 
 void mt76_npu_deinit(struct mt76_dev *dev)
 {
-	struct airoha_ppe_dev *ppe_dev;
-	struct airoha_npu *npu;
+	struct airoha_ppe_dev *ppe_dev = NULL;
+	struct airoha_npu *npu = NULL;
 
 	mutex_lock(&dev->mutex);
 
-	npu = rcu_replace_pointer(dev->mmio.npu, NULL,
+	npu = rcu_replace_pointer(dev->mmio.npu, npu,
 				  lockdep_is_held(&dev->mutex));
 	if (npu)
 		airoha_npu_put(npu);
 
-	ppe_dev = rcu_replace_pointer(dev->mmio.ppe_dev, NULL,
+	ppe_dev = rcu_replace_pointer(dev->mmio.ppe_dev, ppe_dev,
 				      lockdep_is_held(&dev->mutex));
 	if (ppe_dev)
 		airoha_ppe_put_dev(ppe_dev);

---
base-commit: 2dcd468aff400f859d8e520e41814e7fd35e35aa
change-id: 20261207-mt76-npu-sparse-fix-9c2c04286e56

Best regards,
-- 
Lorenzo Bianconi <lorenzo@kernel.org>


