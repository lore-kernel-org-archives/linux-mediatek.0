Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00153606A31A
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 01:01:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CyPt5p+L;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=i8blVhJS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ey2SJTfw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=r8fmjW+LzFouUh5KTovYS0ixgH3MdELEA3J4gb1cKqs=; b=CyPt5p+L5lvzam
	5T/wSMsf3fNXUSZoSoTjYbULW93MS03zD3z12yBhBm41BwYk8WEIes7MEZqlLk0A5grtKQst2Zy9C
	3vF1dDAKdGtZoW50DmT0xMYaq3cRwM/lUoOWPcwzDvy8UpNduh6TzXlaTf+8svUJqew2TlTkABgxr
	ZH3aEyxRwHUctZrXknyOpTJn3HZbrV6JzfaHAPTSWnqcDbgtpdpLVI6vN6Rads/7uJOuphezYjkLk
	pe5gljHEyIE0Hqzzvax5E8i+Y5CHQjSUznhpz0EZpo8LGld2ca9Ew/caC+D7ye2LU+W1uUBRd2HCd
	SMaTfxiBi1apv+XYQF2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYjN-00000009pz6-1Bfw;
	Wed, 02 Dec 2026 01:01:57 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYjJ-00000009pxb-1AN8
	for linux-mediatek@bombadil.infradead.org;
	Wed, 02 Dec 2026 01:01:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=r8fmjW+LzFouUh5KTovYS0ixgH3MdELEA3J4gb1cKqs=; b=i8blVhJSxgtWwT4SBlilVvaEBc
	yhCyIgylssQIcx5BMXW+0haXvZVswG5y8KRl67Mt0b/B9n/vy9Pt4cuu+qGeaSQVxDJFfS9j6Fcat
	9iQSwITTFYfa7UohbX/AYrBY0hvjnzVihrmUVuL3F4JNpoOA+n16OrU70lYPc/F6daKDR98DfnrVN
	O/CbPZSa44kIrmKwUZ7BpMDiq4ad2Pv3IBrFm6AXSpJIfLhnFyBY0O+tJHkbJ5lcdC3kzSU6IHGF0
	J5wQdxcYFh3VrnSCDYrF0X36dHjl0hfAhtOn3KpjdAds06CQ+uoM8S423tOudADwiNZLwyr7US5dw
	VX2zwGLQ==;
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYjA-0000000BfBK-1QPA
	for linux-mediatek@lists.infradead.org;
	Wed, 02 Dec 2026 01:01:48 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-38644aedba1so20996273eec.0
        for <linux-mediatek@lists.infradead.org>; Tue, 01 Dec 2026 17:01:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796173302; x=1796778102; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r8fmjW+LzFouUh5KTovYS0ixgH3MdELEA3J4gb1cKqs=;
        b=Ey2SJTfw2DWVP7yRkGfJjb8lbCYtFIWI4nk/vcOGea+JoADjJdTj2yanHqwOK01EdF
         iotg02RvnnhpB2/n0W2ZZHjFUPyWnLqvg+UowhXPphyQjpmbMiFVY/AU59pqHgm8dzmW
         xUhuHzcY1167By389YGtJH/40bwUfF0lCVS/asntWRiPZINO4hEERri0QVZJSkgXEyVG
         Lu9MuSpI3v1V//jJ2WZ/LnlmbdS8WY94iMIHOhve+YcKiq/SHw+65gBxfkFJ+VaXAcfD
         vt+aY6YetEV9/zlfiTQ59csuBwHrILf56e1fu3XUFDyQKfz32I5cmTp6EXiDo2o3YXeq
         ZQuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796173302; x=1796778102;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r8fmjW+LzFouUh5KTovYS0ixgH3MdELEA3J4gb1cKqs=;
        b=ynnKaYTtg0J3Jdjgo5+ZFvdMk6CXbiqkBVD/DAjMch+3XL2r/DPhpDwAJSP61prqWg
         TfCCcE0lV7uZuZEr4ZGgE1l5LyBdECLpx/PYcxiSz3f3rr2895uQlceQ4xw1mhIwMc/m
         rDWejJ1BhAiYIOWWsyMWR/Kt/7N43Cg+HPMRj6/Y33Ks5Fu/vkz01WCsszM+F7R/YKnX
         TbukSjB6PPIpNU1TWiKv5+stiGNSfnPWu9TkEe9zaw03LQHD9yMjgI41WYEqvTP6MfGf
         bOhPHxphwNwmx2YND9nm03FKY9XP9YMPQ2uDZPlla0Bq5mjlIJefyxa9RTycYDhql0Am
         sqSA==
X-Forwarded-Encrypted: i=1; AL+hErHhy5RKshlkrnlvWHX6xsF4XAHeGgKwGNwOSuQmOsv7unusRzU/VY8Y9PtG+6MrwYa9yh77V9X7Jsqj+fuetg==@lists.infradead.org
X-Gm-Message-State: APuU4Z+BWAq9HCH0xTaxHYrNyhBN40oDP3ceaPof93z7iCuOARUYNgzf
	agyqcDj3DSNFAT3PtQ0uVKK/5QUUCaq4BxEhbkWGUh8+es2u0ABnfKWc
X-Gm-Gg: AZFdTZfHf2/+cQ2pS/TAmzGkuqbArQUyBLqfH3slUFkxzc1jbsLemzgebYblJKDxjWX
	hf29O7v1uYiO2uzq+0kTpimyNPP1eX0wRKx+ZnVa244XF+y2Am/6v4/Neurtj9fVdmyp6GzBjMG
	vcXAqdo0LU161tvhSlqKSaxGk+8Kv+InMmkrcr+seaxmVJsLqDhE0Z7y3jhXjS/V1zvJymlbvAe
	nsz7pxzjxgAASoRuuQers+o6YXsCaec6jn7992uiFIuLER0TcxbV+NM3IaPwmmvBMYVIf5KEten
	r0qkLaIYVvunDsC3aee1dyMDqUtb4jv3Jma09kK2pUnldB9bcqeQvLB242mBWs2SbxwRjkNvrt5
	Qx+GN1eOmfUqR3Crk3h1Lwvme9LvD9WkWrlwQU96jjz/hHZtgpsqEthpCpWvxx0T5QEHqFZCuUN
	o/byDnDP8NPLnnCP7HHuh/fyWrYbw4hqkLtXFRLkXdZFFZyOqRYMVAX258+b9jgLuJNwP3kbAjM
	0ktERx9X24nGVLn7OCX2yxSRwSV7XKkHroMpcmpTnDvKiYO7bWSwTOVF0b21q6gL0pJ0W4oWtP4
	IfPs2VOexYENvSI0WvgVDpKEWC9kmbisvKrGiZqOCTglgd0t5UjAZnY=
X-Received: by 2002:a05:7300:c01b:10b0:386:c3c2:a37b with SMTP id 5a478bee46e88-386c3c2a444mr28074326eec.4.1796173302001;
        Tue, 01 Dec 2026 17:01:42 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm138917113eec.10.2026.12.01.17.01.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:01:41 -0800 (PST)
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
Subject: [PATCH mt76 2/3] wifi: mt76: mt7915: fix out-of-bounds read in mt7915_mac_add_txs
Date: Wed,  2 Dec 2026 09:01:29 +0800
Message-Id: <20261202010130.442099-3-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202010130.442099-1-maoyixie.tju@gmail.com>
References: <20261202010130.442099-1-maoyixie.tju@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_010147_040913_705DA139 
X-CRM114-Status: GOOD (  12.44  )
X-Spam-Score: -0.2 (/)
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mt7915_queue_rx_skb() walks the TXS entries up to skb->len. A frame of
several DMA buffers is not linear, so skb->data only covers
skb_headlen(skb) bytes, and the loop reads past the head buffer of the
skb.

Bound the walk by skb_headlen(skb). For a linear skb both lengths are
equal.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 3de4cb175656 ("mt76: mt7915: add support for tx status reporting")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

 drivers/net/wireless/mediatek/mt76/mt7915/mac.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/mac.c b/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
index 334af60f543e..2265f9adb336 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
@@ -1060,7 +1060,7 @@ void mt7915_queue_rx_skb(struct mt76_dev *mdev, enum mt76_rxq_id q,
 {
 	struct mt7915_dev *dev = container_of(mdev, struct mt7915_dev, mt76);
 	__le32 *rxd = (__le32 *)skb->data;
-	__le32 *end = (__le32 *)&skb->data[skb->len];
+	__le32 *end = (__le32 *)&skb->data[skb_headlen(skb)];
 	enum rx_pkt_type type;
 
 	type = le32_get_bits(rxd[0], MT_RXD0_PKT_TYPE);
-- 
2.34.1


