Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C05E606A31F
	for <linux-mediatek@archiver.kernel.org>; Fri,  1 Jan 2027 00:14:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=29Y9S5QT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s1Hc+erc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NpxsjZ9hnNH10pwHdNQxAJ+kdsV77RBLt4m+MNEMpOc=; b=29Y9S5QTFnz8Pbv5AOLjpUgPCi
	dwhpTJRwoe/LqA2HLnx6BKJDgurvqtTGjRm+QB7txrzWIS+ezcn06MlYkzgXuXy3a0CTob8cdeJe7
	2/WtYhbEbnpRR/EHiv4k341pyg4E2xErcCg58Q5yBHgeoayEl2uoLbbteufmQZF3APTsNfqrowhoI
	CkFGK0W6invlaf5gAHflaROiiJKcOazYCmhNmhE6IoWhPhcbWmZoN5b8SX5oW5BHqNfOeba73t/4f
	h6Gq8fmeoKtxM0PkMKHmixik6IxFUhN18PqxbXN40V2mv4U+lSdmg8B/tB0KVnHqzLXjDf4jC/7OD
	g9n6OG9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQHv-00000000ipZ-0gta;
	Fri, 01 Jan 2027 00:14:31 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQHs-00000000ioa-2ejQ
	for linux-mediatek@lists.infradead.org;
	Fri, 01 Jan 2027 00:14:29 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4f16819c856so3227504f8f.1
        for <linux-mediatek@lists.infradead.org>; Thu, 31 Dec 2026 16:14:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762467; x=1799367267; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NpxsjZ9hnNH10pwHdNQxAJ+kdsV77RBLt4m+MNEMpOc=;
        b=s1Hc+ercwfoH7LQApvbNjWMEUYbcp7FlHzddm+GKlDQJ8rqPYV1gNH3Gu2ug0MBsQQ
         +zaZHOaCdbgv1inIgy0giikqovuW+rZD6g+LCLXYwqYifB5rTnQlgAn1Pa7iDaHZojOJ
         Mt4Bifpc2YJdg6xuHXMYr4GIv5M39Gfte6cHmfBuAhVqnJnGl0sUOpt7M35mj3zZhSBc
         dd4ZXoZjCe05X+92qLTQWbTdqOjkEObyTrOwG5WpUvtwWrNHnlL6KFJEuZZ71+/QEcfE
         DS+sRD5kbo/LzlKkf+G/OYvJa4iLpoY6NiUuzB8s9ZVsaEK3JVlBaphPIKefkXU8iQJ8
         dLcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762467; x=1799367267;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=NpxsjZ9hnNH10pwHdNQxAJ+kdsV77RBLt4m+MNEMpOc=;
        b=r4uyRRh/2UsP8crAO6M4CezIJ/3/H8Ark5b5C/uFX+JaWgJ5uCC69oCJYJHuVxJ8UQ
         PmGQS7tNuL+nJnwzaWnTIgIB5pIrh1T6rwV5HS9oQq5ALbPaxoEKCOh1CELLV9lHrgC5
         lpbbZcr1kbW4vATATyveXcdm0sGOQYB+EYbxcY6xNzYX7E8cqqQtRrq8pc8Y6+mNSnWf
         Grooe14A+u32KsIlsvRJxmA5dgg3bsILMrPq+EAkUmeqkqJU/9akPxMjAeb18e+8Jyme
         HBbqfDmd/34spdwKvwhI6cTQ+TzXX9Gk0/vi4XkkeAZcULUdpGVSo/LX1k5w1++c6+uC
         7jrQ==
X-Forwarded-Encrypted: i=1; AL+hErEn+e1R2ksmhfurG553M3fOj3WRu7whidTa/xivHYpNws60oAqbUU1lGqFeVEZMlC0uBCKA0+kOonO+Qxg38Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uGg0gOkmDno8KlnVqqeQUfQdL7EUnvvWN95LJz2IPVZ9LlzA4sG
	ymUzwQsor4fTyJeuL1njt7q+OaUnWuIEjMdnmSCwrRPByEdJWkheuW2G
X-Gm-Gg: AZFdTZcL4tm6A63Hr065bObM3GL9GkeG9HwENPTiixS4jH1FgwZwU28uhJt+cxaNYfB
	1FcY4hy1w8iKzk1lE/oJHiZYlnKnM5kztHWX0/AsFMW8dQaT/aumvm9xGGe8+t/Dp4A7m8h0RK5
	eCub4gHBRSaMTq/fKOP0sW6Y4HrVPR4tAtvVn5wvohlwKsiyn7rC37/oJVAmTXHXCOU1P/kUI1T
	U6HtSlZgOT63X+k2UB2iJDRaXqoqLA5vLYW0TFFfTbCI/NU1V/mRR6nAx8M/OTE6BlMpo4HFMxI
	BdS5OZtPHSmmrewIPkok6grwnz4HkJEiVXLWi3HEUILda8WAugxIwqKJ+mUfDxmqE5MmYMoNi9Z
	QC2owJypnbJ3epLw90pGVjMjXIN6qair0UrlTi1EzEpiL34igxgX8ZcgCfXSzyXDVdkCz8+ohnn
	2fevtnauazTEAo6yFQIWKgALKXvyezL3CXyYQiKCpSg8txUimINK/GZwUIv2tsDWietGnnzh05O
	a3KMgrSV5WgA9l//VbyncnqAp5vbTscLzvR2doeeTaHKtI96Xe+E4srWaFLpQ4rV7n9ubacl/3Z
	22u/nBb54RbP9LMuWnNXrN0AbFjCLJKBLNjEjUc87G0H94s5tNW3NTXMLuLx8vrwqNKjZsPzV3B
	uuO8=
X-Received: by 2002:a05:6000:41c4:b0:4f1:532c:4822 with SMTP id ffacd0b85a97d-4f1532c4b58mr29017426f8f.17.1798762466533;
        Thu, 31 Dec 2026 16:14:26 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm79368295f8f.9.2026.12.31.16.14.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:14:26 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:14:19 +0300
Subject: [PATCH] wifi: mt76: mt7925: use GFP_ATOMIC for NAN notifications
 from MCU events
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-mt7925-nan-gfp-atomic-v1-1-f2893bd95d79@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6DIBBA0auYWXcSRIvaq5guEAY7TUQD2JgY7
 y7a5Vv8v0OkwBThVewQ6MeRZ59RPgowH+1HQrbZIIVUpawETqnp5BO99ji6BXWaJzbYKqqssI1
 WrobcLoEcb/e3f/8d1+FLJl0zOI4TSROsGXkAAAA=
X-Change-ID: 20261230-mt7925-nan-gfp-atomic-86e3d0d7a6f4
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>
Cc: Stella Liu <yu-ching.liu@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762465; l=1998;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=AYX0Vb0K5SbOXwflxThhKHq/yrZUACWmN3det2+YCog=;
 b=CwC6L57rZMka8HreKvhSMxCU0txUefPEGHepF/XorlvMLmdOxCbk7qXmYeA10THSce8ZnP2+b
 j3nLfhm03b2Dz/Fyb6CSVREeTJJ3B/PQoW4VEEuP9VQeNvqoEZxt5sQ
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_161428_689229_9B4181EC 
X-CRM114-Status: GOOD (  11.88  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mt7925_nan_handle_dw_ind() and mt7925_nan_handle_ulw_update() run from
mt7925_mcu_uni_rx_unsolicited_event(), which is called from the RX NAPI
poll on PCIe and under rcu_read_lock() on USB. Both pass GFP_KERNEL to
cfg80211, which allocates the netlink message with it, so they can sleep
in atomic context.

Use GFP_ATOMIC, as the other notifications from this path are already
deferred to nan_deferred_work for the same reason.

Fixes: a5487a682406 ("wifi: mt76: mt7925: add NAN MCU helpers")
Fixes: 0ed6ac64344e ("wifi: mt76: mt7925: add ULW event handling and peer ULW update")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
NAN must be started, so this needs a privileged user. No reproducer was
run and I have no MT7925 hardware. Build-tested with LLVM=1 W=1 and
MT7925E=m, MT7925U=m. The two lines are unchanged in mainline, so the
patch should also apply there.
---
 drivers/net/wireless/mediatek/mt76/mt7925/nan.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/nan.c b/drivers/net/wireless/mediatek/mt76/mt7925/nan.c
index ce2571832c..4fbf4bf8db 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/nan.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/nan.c
@@ -476,7 +476,7 @@ mt7925_nan_handle_dw_ind(struct mt792x_dev *dev, struct tlv *tlv)
 		return;
 	}
 
-	cfg80211_next_nan_dw_notif(wdev, chan, GFP_KERNEL);
+	cfg80211_next_nan_dw_notif(wdev, chan, GFP_ATOMIC);
 }
 
 static void
@@ -627,7 +627,7 @@ mt7925_nan_handle_ulw_update(struct mt792x_dev *dev, struct tlv *tlv)
 	attr.ulw_overwrite = evt->ulw_overwrite;
 
 	cfg80211_nan_ulw_update(wdev, (const u8 *)&attr, sizeof(attr),
-				GFP_KERNEL);
+				GFP_ATOMIC);
 }
 
 static void

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261230-mt7925-nan-gfp-atomic-86e3d0d7a6f4

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>


