Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A82C606A6B3
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:51:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H5SUAXtZ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5S+PZu8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Fc4TeUOlgbM+bzdbGB2+nYFqNdsKIvPvf9UnPU8Ybyc=; b=H5SUAXtZ2q+EO+Exx6Kt0AYaWV
	SCUZ7yMOZsc5hLIibiYoprjIFgLyLxaczgDB4l3udjRkkNvo6i298TPMcY3hGVTlvCG0RRVZAnsnK
	5SVqrnaxQgGr29nprSGt9f7v4940aSjTjr3FBcstYfVzTN7Cfxd0RU/N4XtGzwOqE5tHN3QxyDpA5
	R4ClqrnLJ1T9Re5wsjjTBaKfOaho+mcbW/P4qofQLyN2Sj4cZcKnGMskN+Xw4A6L6McnmKnZ4qaVi
	nfQ+DYJLlcdGSaGZmpA9HqLv9sp/3EgwjqPJf8iaKC7/PXEQyc+rFCmbJamvJYf5lQ6FwN9dhRc8g
	Zc8m/uHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpnF-0000000H3VG-3KKE;
	Fri, 11 Dec 2026 01:51:30 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpnD-0000000H3Uq-0nxN
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:51:28 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-389b2887035so413656eec.1
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:51:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953886; x=1797558686; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fc4TeUOlgbM+bzdbGB2+nYFqNdsKIvPvf9UnPU8Ybyc=;
        b=H5S+PZu8a/Dh3izOz/iuLKiDFC6VItv0Fb6ASuzqZp1OWXqaQSv6fddOdf3gvaogdN
         7S/PhKDlP8updobZnbvdurPiAbbuVsvCV5lii0O7GcaPFWTI5bz6Cnp/I0iBOkZJT8l1
         ksH/hzR2TX/dot+YjvufS9s0DsBUregVzn93/yw3OU9PksfiXPk0Ez8RjP4+raCQ01FC
         f+REtiUmXjPbiydTi/u/tjGNN5PAO3HCSj88a/ABbmDDtLb9MG39NbbXyl25w5JMW57t
         4loSeHBu8Ri3CcTfGbkr4jr59h7R34WOmY/oA+O5O1lOsHhZxUWnK784TBIUGCyWKugT
         kkBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953886; x=1797558686;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fc4TeUOlgbM+bzdbGB2+nYFqNdsKIvPvf9UnPU8Ybyc=;
        b=nYkGqj8LOfLrkgsKnvdvf8v1/mD3AD8rSF5hki4wpOE9Dk4K9LjFp3MmExbogscdJu
         kLqcABQwjo1eAlR/P8Cjvcr9KdEy2MBlak+Y+boXkUuPR5GxNV8CVspxrBXZp8A0YjXu
         CIus4oE8X8jHML555CQsyYa0rWLKqZ0P0XdkhMep5BgfOvX/WyOojMywODLyGE0RIUU1
         mUdYHf13G5YReAD/uHtvkVnWlbaeL0q1Lf7nTxOi0qLuWMzXbd3X0e5sBvMrnFgX8870
         izwWE3Ipou2zqi9m6WqBPW4qPTEoF/3rImfI90yIj7hipqlfuDrWrQWSZddZCr8fB6EM
         b2qQ==
X-Forwarded-Encrypted: i=1; AL+hErEIWODJaYHDHDfjvP0Zq+efle/Qh40cQlZdLHP908fjAkGGAV1MJCqmj3CTglNDkDwhwyM5heHz2scMmNXw4g==@lists.infradead.org
X-Gm-Message-State: AB4q+uHtwFlY/XKpaFe4XKgftAKKxZFa6MHEXbNC6uZRb4/zxJLl93zC
	caFP8E8JDSqZmlvpOqEkvLCutOlahkJPIW5Xe9uObqY7JIAz5mrEikDB
X-Gm-Gg: AZFdTZdQR6BVmXxxcqIM/dSKg5RXeLAOjQZBxuwkpQPze9l3LHE89zNFTXv2IJeIM92
	6Qp5X45A4p5q5026xaGTLvAQ4WT+U9ZXpHQ2N1MzuJge5gTqgBqS+lf0pWmmVNfKEriVAfzsByo
	0DyvfhJ1/ykqUnU7G0bAiN2skniXGnujT4GWgtRcFDNOLea6LZZ7v8bSOUWKQ21IdMyMSh5478W
	QaWZYplL6DOv3l9Ra6/0hYwnEsictugqP2bl8VXM1n7oXrBcfogk+7glkhGQdgnE4czxFjken6q
	K49AN7llyzLOzxXypMs2L0WZxmO2wNgdfEdEIRA8TgLQAFMZciV81mC9NFoR89j2M18UUv1iDKz
	bE1cEEfQvyjdrS7kBXaTsuOh3m+1HE3pp+j14D927zhm0bs0QLO5vcplGDPZaW7yPaeBeyCr7Hs
	eqaK0MXy5Hs0P9loCCyJEQRTLYMkoPmRghP9lusN4jacp+iZhfyaMooMbphp/2PeKNyk49NPy4/
	bwSnw92zKzsc3XZwIZo5Ta7othBp0c9jjVUA9l8zN50PIrrikZ7I9rWHkiQWJ2nZeue1y9oKGWc
	6qSlLUiQze+NQFCYtH1gIt2rExMTxJK6Lqdb
X-Received: by 2002:a05:7300:6ca8:b0:386:b823:d6c0 with SMTP id 5a478bee46e88-389e34cab3emr874216eec.4.1796953886448;
        Thu, 10 Dec 2026 17:51:26 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77b8d7bsm400648eec.23.2026.12.10.17.51.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:51:26 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH wireless-next 0/2] wifi: mt76: widen TX MIB counters and track PLE A-MSDU per device
Date: Thu, 10 Dec 2026 17:51:18 -0800
Message-ID: <20261211015120.2961638-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_175127_234208_2FBBF2DF 
X-CRM114-Status: UNSURE (   4.78  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This 2-patch series fixes TX MIB counter overflow and per-band
misattribution in mt76/mt7996 debugfs and ethtool statistics:

1. Widen cumulative TX MPDU/A-MSDU MIB counters to 64-bit across
   mt7915/mt792x/mt7996 (fixing mt7915 signed-to-u64 PLE accumulation),
   round mt7996 Tx PER with 64-bit math, and print N/A when attempts == 0.
2. Accumulate chip-wide clear-on-read PLE A-MSDU counters per device
   under dev->mt76.mutex instead of splitting them across bands.

Yanghan Ye (2):
  wifi: mt76: widen TX MPDU and A-MSDU MIB counters to 64-bit and fix
    PER
  wifi: mt76: mt7996: track clear-on-read PLE A-MSDU counters per device

 drivers/net/wireless/mediatek/mt76/mt76.h           |  8 ++++----
 drivers/net/wireless/mediatek/mt76/mt7915/debugfs.c |  8 +++++---
 drivers/net/wireless/mediatek/mt76/mt7915/mac.c     |  6 +++---
 drivers/net/wireless/mediatek/mt76/mt792x_debugfs.c |  8 +++++---
 drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c | 47 +++++++++++++++++++++++++++++------------------
 drivers/net/wireless/mediatek/mt76/mt7996/mac.c     | 17 +++++++++++------
 drivers/net/wireless/mediatek/mt76/mt7996/main.c    |  5 +++--
 drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h  |  4 ++++
 8 files changed, 64 insertions(+), 39 deletions(-)

-- 
2.43.0


