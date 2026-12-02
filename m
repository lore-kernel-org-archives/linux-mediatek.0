Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 374D5606A325
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 01:01:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AFT+2YXx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VS8F/cNX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Cegj9lxYixC07LpbfJmc9TCNOlYfDOofs64XUuqLeEk=; b=AFT+2YXxx6Heg/NMuWLi6XzQeT
	kn1i5QI/QE0bKqHIFGGbNZYE66wWCNISmoBa5h5cpbHj7GyDdTFxfTWrJVp3nAIb0r7j2C3tbZ4rm
	rR3GyZYIhOQQs2j0tzf04BxnIYUhgCYU2NJq89pEB1UpMI45X5dGLl4qyTHMH/MIXPyWf6SIvfNlO
	nT9IAGS/vVax3+5T9fXimqBImyxP0CXqvboVwoIf5E/BFd3e8eE31DvOGwVLt2uPMrRerm8qL+L0W
	Y5Kqf9dTVPQhtfePTh9BHptCQVRejh9bW03tzR3ZBfelHG2eHAHe2pR6j2Pd+LeEpO1YlR5Rumi4d
	bzHbBLig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYjN-00000009pzy-3gOw;
	Wed, 02 Dec 2026 01:01:57 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYjD-00000009pxE-2O6I
	for linux-mediatek@lists.infradead.org;
	Wed, 02 Dec 2026 01:01:56 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-38699cf08dfso17372932eec.1
        for <linux-mediatek@lists.infradead.org>; Tue, 01 Dec 2026 17:01:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796173296; x=1796778096; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cegj9lxYixC07LpbfJmc9TCNOlYfDOofs64XUuqLeEk=;
        b=VS8F/cNX4CKNHyFNQwm2CeaB2vh6RUusb/aoO2gSmKz4fJzFpjgWfZY3IA9MtIdeOA
         mUOxfy/Cs87ad5PNKM6qW73BaiXdyE15fSxP3gURD14GSw7YWKrRQxmU+1iiAK0Z7RU2
         O5vsdom0DM4XdMOd3fsR7XLUdNKKSmvhhBiyPf4Mh6RfLNMgTRwaDDWx7ZJI4PvVLxlT
         tymC07ejfGgh6jwMG2VXrzIs9nJk7FpOJ/SKUtGGgHR8w2aI/YXM6Eu3U4OaSHn1ejdK
         NXPV0XWRjGJHkDclpUIgLp2jCCPUWSV7D1UiHzqO7ZZPNySOfWs++ExBEtJhWS//qy+H
         I+tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796173296; x=1796778096;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cegj9lxYixC07LpbfJmc9TCNOlYfDOofs64XUuqLeEk=;
        b=z86V4bZNQ+Gp6FsjLDi1+QSzVUBmSMtf9H8U2q3S/AWZxGrXbqMDZvrv/F8QQJjfHM
         SroeQTvqK4yQhaQF5UwH1jdfrMUczceQ1vOr1F0z2eOki4tckdDR40G3UgYPFlaOQpSW
         K1nj+XP7GLpYi/+R7NMwhckxjJuYX9ujHtPJMcC2/F2ZTfI8sHxbH7O6VnFgjSAvH+vL
         G7CoCoAD3FTjerBAZRLxzxcj+1rVmri//kQexweBdFVoiplKULlQ8Mi7WLKl061CBj8G
         bVmWcUAUcC18UMbZ+8v7nUGursDW42Tibghn0CgWH8E4M60EvqAy2LnSYHRjHF2crY2Y
         3s0Q==
X-Forwarded-Encrypted: i=1; AL+hErHS4721cKtATz236drcy8tCdM28UD10RwgJnJdb29c7Cr9NpNUdWTwlwJ9MAm861qsSYW30oFxdjyrALmYdpQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/Q9f635dJrEJoJskbOPFbVHjQVWla3iMwubCQC5eIB3QQHGADR
	3X64e8Y0GHpWR1vCQRDuZHXIJR941FpWMCRyCExUs4WW2WG4+gELYv1H
X-Gm-Gg: AZFdTZeQ0pYRAz8EJuaG97fjfTR6z9RVOFXMwlP2Nn6AqC4EQkvtkAwJscYhlRZ5g2P
	gPrDpK1jezQa+LFM+J5DSniDFm0cvX18iAlSAw0yMZraP3tAax75HlhJDs0RmdurFQLXx0fxdWt
	vBs4J0nJdtfWCQjtVGwE7E7ihXh3Mtg42ZNaEzAy6Tdd147+Iivet6prpZIuffzmyW81kQtL2Ce
	4oDE0xXQmrtVjgropPt0Xf+y4dCctZkzZu/31Aa8gG2UtqdGOrFqACDAJRImXznRKbeb6CkO9aP
	yjJc5K+HNtNt7EeoXmiFosKJEo1nmJtaYCV3ecCJAgbZWyGx+uDgX9eIkHn/jHBgcYxmi/dn3/w
	+0CtTYLdEXzLdsWpZN9IU2v0A3yzqTFx+lC9ZxFx0zT6+8PfTiDN76AZYV5wnz9e+16d6KiXoMI
	teGv6cikqPEqNRy+5Qg/NUnSRCtl7qHD8DF0CS3DwP1wSYRTictcgSYJIlnS95iJZ6q66FSdtE9
	BuI8JpR2hSozWf7C48bpKbiaIIS9mGu7EvFxe/YRkR6iEgTO2le0udxJQh7wyRLFS5WaydYlqeY
	M3Zcx2iuUgcYM9tNfLG3+2rNFvzGNuf7gfDTfRe3nkw8lIooqT/lUw==
X-Received: by 2002:a05:7300:da13:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-386d0f061famr20486054eec.6.1796173295874;
        Tue, 01 Dec 2026 17:01:35 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm138917113eec.10.2026.12.01.17.01.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:01:35 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-wireless@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76 0/3] wifi: mt76: bound the TXS walk by the head buffer in three drivers
Date: Wed,  2 Dec 2026 09:01:27 +0800
Message-Id: <20261202010130.442099-1-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_170154_383638_91DB285B 
X-CRM114-Status: UNSURE (   8.99  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is the same fix as the mt7921 and mt7925 patches at [1] and [2],
for mt7603, mt7915 and mt7996.

Found with a CodeQL-based static analysis tool that we are developing.
Each case was reproduced in a userspace harness under AddressSanitizer.
Not tested on hardware. Compile-tested with W=1 on the mt76 tree.

I used an LLM to help write the harnesses and these patches.

[1] https://lore.kernel.org/linux-wireless/20261129193131.3367661-17-nbd@nbd.name/
[2] https://lore.kernel.org/linux-wireless/20261129193131.3367661-18-nbd@nbd.name/

Maoyi Xie (3):
  wifi: mt76: mt7603: fix out-of-bounds read in mt7603_mac_add_txs
  wifi: mt76: mt7915: fix out-of-bounds read in mt7915_mac_add_txs
  wifi: mt76: mt7996: fix out-of-bounds read in mt7996_mac_add_txs

 drivers/net/wireless/mediatek/mt76/mt7603/dma.c | 2 +-
 drivers/net/wireless/mediatek/mt76/mt7915/mac.c | 2 +-
 drivers/net/wireless/mediatek/mt76/mt7996/mac.c | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

-- 
2.34.1


