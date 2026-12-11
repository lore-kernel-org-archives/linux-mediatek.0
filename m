Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81358606A325
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VdHdQ9dK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=syMUZM0T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Vu9XKqDp0LP6uGK5xUuP361pu1vusz2m9ncOjKVpz3M=; b=VdHdQ9dKIjaPO8
	w89wSpr281apKECtMZ7xMeCKs1U+c5+cDSirrdDIObYzPFfTMwlcVw85Qx5tJQ5pNWaxzflKv/CEx
	CCHu6pBmwWXWOd6UYipz1BgNI/dtTr4PxvI1yhXkXcs/u89CnIrgkACJQHVIKXjyN8qHs5fYYUAnO
	eIV5fk6nLvR8d7wwsTceFOw6B7Kdl0l7JJmk0WR0JJJRHJELA5Om+x8hw3+6psd4Mu1M15yVGMa8W
	Q4FJcKgppqYjafmBdICh/KsLMu9KPCOu6S9N75bo9SmaxjjmCAQofEBbbXYIN69vbXBun7B666sgv
	DbOtutB7LThX2j3R2rXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpln-0000000H2tn-0vIA;
	Fri, 11 Dec 2026 01:49:59 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbplk-0000000H2s5-3S0z
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:49:57 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-389abda70cbso278256eec.0
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:49:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953796; x=1797558596; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vu9XKqDp0LP6uGK5xUuP361pu1vusz2m9ncOjKVpz3M=;
        b=syMUZM0TP5HoIC65BCRSNYY51f9cAUraQ+p3M34mnWnQqp1C8O0lCQU3hkJdXgk7s7
         66zpTwtpYsNcQWMWe0UA1nUcHK1EN40rwrIBt4GcO8QUbG01iMVYnXl6k+3BXq/G/wjo
         0pOBY9TnnrFurfpdB33fN378QXcDK6XEWp4PwRx0RG1CeXPc+po8BH5PbxVx2JdZw51n
         jqlf3KU7tTA+X02dz1Jd+ExE7PMiqCRKkrNIMGiyewuu20/cu1xHNEITN1bRytdgYK4S
         rjgu+5fMrHUj3DlJltlFIH3gO9Sv8nKZm6/7s8tYarGts+Vc8/aVeQScq0DkyCKb+2lr
         PMvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953796; x=1797558596;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vu9XKqDp0LP6uGK5xUuP361pu1vusz2m9ncOjKVpz3M=;
        b=g+ibUYH7VPbCHNDDcwNtv9l/fEdH1SJW3skodIzu+DdQASA01N5ZAaYchZHZbYXsXE
         +qeDdS5Fbtee4i34gS7nPxTnSNME9Xi0EiqrhF1Tp3o6trwDVsc6f/2NTQrmfbyDaERO
         uBltcL8Y3/wuZ+74DiJcmCHL03KaV6Btv2c6SQ3iHkl9qNoC760CrXdAq6X9nUArsxMa
         +JOGJd8LbXdUo/UyE7MC2gzCekK5RbfvMe5u6L199ivcqgV1AmHjcLxrL1dPZGzDuipe
         ka+A5F/pLjgFP65b43PNCWMW61iVn2PNxHHXCuF9g8Zh8dMioIYoZlzPyQoPtr1ACVui
         88jA==
X-Forwarded-Encrypted: i=1; AL+hErF30Hqw0fbsO9btln+x4Uue86fb9l19BVm5LP/HIduvSBZUqkKKd8GBS2jTWrcznxR9TgObR2Qoc1DsKZcGUg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGb0JmfAMornQRtrSpiEd0ayvYUuyryNr3ve9EZ8KGYlfpKfbPt
	BIc9JeQK8uXxP7oMkgEWGvyd+OwKEa6xltLCvGCc/lPUPYLBtGkRPtsL
X-Gm-Gg: AZFdTZdIb+MSdQFHDszb3sGN8Oc66pPBF3epas3q+GElypMDspKMc57tW5JtUo3F1Hy
	CUJCqCX73aWLRuH7HTHttp2rMNj/gc1UqUWFMYg5dzQaM8QwZIgRfnfjctq/CM2Gyqc4nWONTiS
	WAoNHlGzrB3VFyT2reoucEEUltBgejBo3uxKt9/l3BoqWIRnsDzbKWUJp34ntc1yRH5I5oqYa16
	DxjNte3aAD+c2A9WVd2FFuSNkp80n0WqWmYL/ikZhoY0JA6ZzZKkJWYA20mgcp7P2DG7pOqwM1c
	TjryBpORgoZpxZmQrl6xeWZBKz4nG79oTFl1rzDlXGsg/1ceL8peYq3E1F5Mt8Za/QyVupbNrpL
	BalP4IA1KDffOZmlxVHxdwcYAB0hkaQ4XM7m64d4SeSUfoHHuUEXjzlkG7f1Qot1Q+NOQ069YZw
	A6jbtAPVHqn5QL9VzXFoeTdE/vp4bfCjiKGliFTC0VZJUJv46QPrZpMZgiv1VSSAuirjr/6pFP4
	fTawr6m6eok+tdRiD6kTIeD8BU218gfDM5+YOFGI8wE6X2xdoee4Zegu0Dd1l9AyZg3W2QgKSku
	HvHSxUo1JLn//XUE5OcElXkrkjxrMeUFYHxE
X-Received: by 2002:a05:693c:2d81:b0:386:9b9c:ef1b with SMTP id 5a478bee46e88-389e34ddb72mr986310eec.3.1796953795593;
        Thu, 10 Dec 2026 17:49:55 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460526sm808354eec.2.2026.12.10.17.49.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:49:55 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH wireless 1/2] wifi: mt76: mt7996: synchronize HIF2 index and list removal
Date: Thu, 10 Dec 2026 17:49:46 -0800
Message-ID: <20261211014947.2958579-2-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211014947.2958579-1-yyh94306@gmail.com>
References: <20261211014947.2958579-1-yyh94306@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_174956_869399_DAB9632A 
X-CRM114-Status: UNSURE (   9.08  )
X-CRM114-Notice: Please train this message.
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

hif_idx is incremented without holding hif_lock (and read back unsafely
afterward) and mt7996_hif_remove() calls list_del(&hif->list) without
holding hif_lock, racing against concurrent HIF2 probes and
mt7996_pci_get_hif2() lookups.

Protect hif_idx allocation (capturing the local idx) and list removal
with hif_lock.

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 mt7996/pci.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/pci.c b/drivers/net/wireless/mediatek/mt76/mt7996/pci.c
index a7c23b33..70343f5a 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/pci.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/pci.c
@@ -64,8 +64,11 @@ static void mt7996_put_hif2(struct mt7996_hif *hif)
 static struct mt7996_hif *mt7996_pci_init_hif2(struct pci_dev *pdev)
 {
 	struct pci_dev *tmp_pdev;
+	u32 idx;
 
-	hif_idx++;
+	spin_lock_bh(&hif_lock);
+	idx = ++hif_idx;
+	spin_unlock_bh(&hif_lock);
 
 	tmp_pdev = pci_get_device(PCI_VENDOR_ID_MEDIATEK, MT7996_DEVICE_ID_2, NULL);
 	if (!tmp_pdev)
@@ -76,10 +79,10 @@ static struct mt7996_hif *mt7996_pci_init_hif2(struct pci_dev *pdev)
 		return NULL;
 	pci_dev_put(tmp_pdev);
 
-	writel(hif_idx | MT_PCIE_RECOG_ID_SEM,
+	writel(idx | MT_PCIE_RECOG_ID_SEM,
 	       pcim_iomap_table(pdev)[0] + MT_PCIE_RECOG_ID);
 
-	return mt7996_pci_get_hif2(hif_idx);
+	return mt7996_pci_get_hif2(idx);
 }
 
 static int mt7996_pci_hif2_probe(struct pci_dev *pdev)
@@ -233,7 +236,9 @@ static void mt7996_hif_remove(struct pci_dev *pdev)
 {
 	struct mt7996_hif *hif = pci_get_drvdata(pdev);
 
+	spin_lock_bh(&hif_lock);
 	list_del(&hif->list);
+	spin_unlock_bh(&hif_lock);
 }
 
 static void mt7996_pci_remove(struct pci_dev *pdev)
-- 
2.43.0


