Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 904E2606A31A
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CZ3BqxzG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ywvBFUId
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gP2gQeOEWaxoCh/aOR36DjBnwqsSV1hvbBV7wVxUwVQ=; b=CZ3BqxzGHNY536
	A6Qt3a0LUwje2iUm39Ujj0Bj/5b/ufskV3j06mzUC3gRHU3KRudIGx7ma1JAIuJataqf5ZsvdLFau
	xr4/p1f9qzUSs6wNloM24ezfEVLNQRgyIc0BKiFnh2aLi9BJlICG6P6rGMw7UmaYVS81FgTWNoItw
	GXMko5SX3TziwEB4uZvL4+7Bz5Oxr0jbNe0wzZfB1vDV228JLdr899xeNtZ9tcdpFDmYKdDmTxM7a
	E7mCpBjWoSNOomkNZlEHA/pixaEQnE4FQ0mH7ji2uIhUSupSkZjizcVGd88NcWrTHseFZ6ndHNx59
	BMustT/xRml7dBwDPUIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbplp-0000000H2vG-1Dur;
	Fri, 11 Dec 2026 01:50:01 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbplm-0000000H2tN-3zIZ
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:50:00 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-38747f42472so611606eec.0
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:49:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953798; x=1797558598; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gP2gQeOEWaxoCh/aOR36DjBnwqsSV1hvbBV7wVxUwVQ=;
        b=ywvBFUIdSH5mIZENhg/jnmz9kiCuHbiTuLGk/BPwTlxKhVgJZv+0h8TUwUBGetPTPp
         0yVCYWzPljjNB3G+C4aYY0taMDmIjFvQH2Z0uufeS+CWGc7EMpXn637wpJaGv2fyrvVq
         VBaPXcFCSk9nKFJ4nt0BctDpffK8JNsTEhiJ8RwkpqlTVeOzH4x+skhxQuJ00LxnT2jg
         36tDAzahPcwm3RWcITOYy20S1O1rpqatR+a+SbuUrVqi3jhi6/BctZln14Z3HBAZh8k8
         N8HBn2MSz7vf2HVZA+GkBsHJLTdbmnBPcwJSbtAEjkivUOPQUv5RYK4tr5JERQKqGEbA
         InJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953798; x=1797558598;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gP2gQeOEWaxoCh/aOR36DjBnwqsSV1hvbBV7wVxUwVQ=;
        b=AYkAD0vhP/J0TrrGGmtb8JMTrVpqi1Pm0iifQDM+52aOaSa74ZhcJNRpdvDfljMmPT
         iZQoieQsfMytykJY6Y0hjL0RojVfsfeR8vBNTkCctroqNa5E6HEIDCPT7uOKMpAO+dN/
         jvEmyO1eokgVg+9sOU4ICKaiDOaSF4RzO8HjL84A0qOXnJt1xcrQKG4svixqpgQU1uSy
         bn3WfRyscyOlxTQSuLZK7gb8Z7jAjZ9VJy0nJoNmXEhPNzmxioLxe8G9BRSWPQFpxvue
         U33tqrXQBK62w+9uAOuz+VM2vmmtMRO1y3Omyv7Rn4HXJqqiFPHV/xySM90hur6GRQyc
         dVTw==
X-Forwarded-Encrypted: i=1; AL+hErG/3StobsOrOcPP5V4VlgqTK7SDctHKwr+f75LRt4d2Ffg6t2DtOMzWVWu0JT/eROgSTA6gxhVhCK7kf1Qdng==@lists.infradead.org
X-Gm-Message-State: AB4q+uEYWi/9UyFC9WoqqVu/TanFMG5rUWnfFDxjdXXPoplUnDdTrXjl
	qlyzOza+k8HEeqFeft2xilca/GYYVznMywBH6KwjzxFcC/dsbYc17plMS09tHHJF
X-Gm-Gg: AZFdTZerIa8yD8ujeCqNeIuzEQm1yU6OMJVY6Z4GQBYYFDzMfpDJxDO5fBTCd1JzZJH
	///dpAUO3oR9BQgAIn2b8rRQodMSk504I98R6Q8qxc8fwL8nRJGcJGvlnKmDkexzbpYwMwbwZVy
	QOgtq5Ib6JbsPfsYnf2Zv4EsFBvX62jKuYjMd+UG5SPclt0q8mrza2SDwMsA2ZKnQEn4xl7+61U
	B7kcd69VqLuJqt5hzFewxdgdNcx/9r1LrD6YQIfFKaVokW9haA1+eO99n7EmQ34SAeBBvymIiD8
	BZ4K80wMrXbjtFavUbOoPJVAmIK09H0vcBBy7n559Kqk2sM+VF6DWQlrDany86rtbRkNJ/H3Bt1
	Ire7iY20NKumWMS7ZSJzYBxyPkkJI1SuvAeCho70xtnTW0o8R6zNM/WT2Tg/m4uzfTAU8emy6Pw
	nDOciTIPm5Ur2CVPnu+VoweQlvbEtSY8wv3BEYxQsLhEyeNtsNVQU5hkWuU3oG6fz47pChnKjkw
	4NfU2wf/HlKLf+C3+e0JQZFdNj3mTnKPqqXTORdz9yeyQgdLorN0NEabn6aAc9XkmnLCvIzycRQ
	Z2G6PpXUqhxaSuSfDciIAe88lqUsj2qQvUZi
X-Received: by 2002:a05:7300:1894:b0:386:ad86:21a9 with SMTP id 5a478bee46e88-389e35db59dmr956889eec.13.1796953798247;
        Thu, 10 Dec 2026 17:49:58 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460526sm808354eec.2.2026.12.10.17.49.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:49:58 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH wireless 2/2] wifi: mt76: mt7996: balance HIF2 device refs on probe/remove
Date: Thu, 10 Dec 2026 17:49:47 -0800
Message-ID: <20261211014947.2958579-3-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211014947.2958579-1-yyh94306@gmail.com>
References: <20261211014947.2958579-1-yyh94306@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_174958_996979_BCF68056 
X-CRM114-Status: GOOD (  13.19  )
X-Spam-Score: -1.9 (-)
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In mt7996_pci_probe(), errors between mt7996_pci_init_hif2() and IRQ
setup jump to free_wed_or_irq_vector or free_device, skipping the
put_device() under free_hif2 and leaking the secondary PCI device
reference. In mt7996_pci_remove(), dropping the HIF2 device reference
before mt7996_unregister_device() releases the reference while primary
teardown is still running, and dereferencing dev->hif2->dev outside
hif_lock relies on devm-managed secondary driver memory.

Record the referenced struct device pointer on dev->hif2_dev while
holding hif_lock in mt7996_pci_get_hif2(), release it under free_device
in probe so every error path after lookup drops the reference, and
release the saved hif2_dev pointer after mt7996_unregister_device() in
remove. The saved reference pins the secondary struct device through
primary teardown.

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 mt7996/mt7996.h |  1 +
 mt7996/pci.c    | 27 +++++++++++----------------
 2 files changed, 12 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h b/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
index b11143fb..2f52dbe8 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
@@ -488,6 +488,7 @@ struct mt7996_dev {
 	struct mac_address radio_addrs[MT7996_MAX_RADIOS];
 
 	struct mt7996_hif *hif2;
+	struct device *hif2_dev;
 	struct mt7996_reg_desc reg;
 	u8 q_id[MT7996_MAX_QUEUE];
 	u32 q_int_mask[MT7996_MAX_QUEUE];
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/pci.c b/drivers/net/wireless/mediatek/mt76/mt7996/pci.c
index 70343f5a..3c134f98 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/pci.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/pci.c
@@ -29,7 +29,8 @@ static const struct pci_device_id mt7996_hif_device_table[] = {
 	{ },
 };
 
-static struct mt7996_hif *mt7996_pci_get_hif2(u32 idx)
+static struct mt7996_hif *mt7996_pci_get_hif2(u32 idx,
+					      struct device **hif_dev)
 {
 	struct mt7996_hif *hif;
 	u32 val;
@@ -42,7 +43,7 @@ static struct mt7996_hif *mt7996_pci_get_hif2(u32 idx)
 		if (val != idx)
 			continue;
 
-		get_device(hif->dev);
+		*hif_dev = get_device(hif->dev);
 		goto out;
 	}
 	hif = NULL;
@@ -53,15 +54,8 @@ out:
 	return hif;
 }
 
-static void mt7996_put_hif2(struct mt7996_hif *hif)
-{
-	if (!hif)
-		return;
-
-	put_device(hif->dev);
-}
-
-static struct mt7996_hif *mt7996_pci_init_hif2(struct pci_dev *pdev)
+static struct mt7996_hif *mt7996_pci_init_hif2(struct pci_dev *pdev,
+					       struct device **hif_dev)
 {
 	struct pci_dev *tmp_pdev;
 	u32 idx;
@@ -82,7 +76,7 @@ static struct mt7996_hif *mt7996_pci_init_hif2(struct pci_dev *pdev)
 	writel(idx | MT_PCIE_RECOG_ID_SEM,
 	       pcim_iomap_table(pdev)[0] + MT_PCIE_RECOG_ID);
 
-	return mt7996_pci_get_hif2(idx);
+	return mt7996_pci_get_hif2(idx, hif_dev);
 }
 
 static int mt7996_pci_hif2_probe(struct pci_dev *pdev)
@@ -146,7 +140,7 @@ static int mt7996_pci_probe(struct pci_dev *pdev,
 
 	mdev = &dev->mt76;
 	mt7996_wfsys_reset(dev);
-	hif2 = mt7996_pci_init_hif2(pdev);
+	hif2 = mt7996_pci_init_hif2(pdev, &dev->hif2_dev);
 	dev->hif2 = hif2;
 
 	mt76_npu_init(mdev, pci_resource_start(pdev, 0),
@@ -218,8 +212,6 @@ free_hif2_wed_irq_vector:
 			pci_free_irq_vectors(hif2_dev);
 	}
 free_hif2:
-	if (dev->hif2)
-		put_device(dev->hif2->dev);
 	devm_free_irq(mdev->dev, irq, dev);
 free_wed_or_irq_vector:
 	if (mtk_wed_device_active(&dev->mt76.mmio.wed))
@@ -227,6 +219,7 @@ free_wed_or_irq_vector:
 	else
 		pci_free_irq_vectors(pdev);
 free_device:
+	put_device(dev->hif2_dev);
 	mt76_free_device(&dev->mt76);
 
 	return ret;
@@ -245,11 +238,13 @@ static void mt7996_pci_remove(struct pci_dev *pdev)
 {
 	struct mt76_dev *mdev;
 	struct mt7996_dev *dev;
+	struct device *hif2_dev;
 
 	mdev = pci_get_drvdata(pdev);
 	dev = container_of(mdev, struct mt7996_dev, mt76);
-	mt7996_put_hif2(dev->hif2);
+	hif2_dev = dev->hif2_dev;
 	mt7996_unregister_device(dev);
+	put_device(hif2_dev);
 }
 
 struct pci_driver mt7996_hif_driver = {
-- 
2.43.0


