Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C22E1606A31A
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:51:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=abpuSwXC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RkDXBrdm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZnXAwgV4C26LKZKErylHZhTN88AB/JHL3urjgirCodg=; b=abpuSwXCszPg/X
	rCNHV5dqfJpDQhunsbmKZeJHh/UcwVHhbeUnIhPfIXWwqECcxBI/7H9APW3nqSzmhNElsZTUQZMF6
	S3C31if0BnjlQhd9rqj406264q84W+hU/D2DlHo0yfkyNnU/j6sb9B9lgq0W9bkOUOTmQo/S6lE2q
	aSBHi0KhkFarIsZ4bhncGcRkwag6N9lj0hj9OhmMI3bDb4EYauRZgvjOXRo+F9mFTBTOF6qNSLZnq
	H0Q++7c+r+2Slp5IjVE5h5R35IiJDLwSjIH2SzjHiyU1Nych1cIOWf720sCUyT6enRZVTbyygKPot
	FdSH6AD5OZEpF3TO0Cfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpn0-0000000H3Ok-2BkV;
	Fri, 11 Dec 2026 01:51:14 +0000
Received: from mail-dl1-x122c.google.com ([2607:f8b0:4864:20::122c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpmy-0000000H3ND-0IbL
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:51:13 +0000
Received: by mail-dl1-x122c.google.com with SMTP id a92af1059eb24-1b589050416so824657c88.0
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:51:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953871; x=1797558671; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZnXAwgV4C26LKZKErylHZhTN88AB/JHL3urjgirCodg=;
        b=RkDXBrdmp5RIooUSvy4qWNNGsHYs8qYIPa/KhO149mkNBnJyzZx5FWc7RVqD1aA3zR
         wFgQfZJJweBSEpzj8zjfNSVouUyeB9JpcXuvRSfMVUKCxIgbG6MuF8poO4wt2MXT2J2g
         teLgfsoW3IAoUKZOi55SvWBuVvWITxhz5mFhzTLg234MGl7bRzd3lBS9A5UI3dhajGH/
         wmf6sEkKcYMHvMolGqnbKdux8bxESSYNiXjBJ3Y2ZeCd9TagPgfblqVQQyZwmiM6X95I
         UuOv4TTD48ZfHZtF8yexFxlcN9274/v0yeot1hq8mJL5IevI2317kg/49cyiKdy8jkRg
         S69A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953871; x=1797558671;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZnXAwgV4C26LKZKErylHZhTN88AB/JHL3urjgirCodg=;
        b=EuWvKaKRn8l15iUjHIcpwoIm1NLtxF+rVvBCnVPLwBSCx6YZlZOB4gq8rqY+5KzYiB
         08v9ZD337Y7mJ924IkD6bJLrv1zPib+9haBAmgeL8nvHR5fiaBj66Y4tI0y/7lxuE8tH
         0A9jmrQrdABR+Yt2OMRkY4qNKsEzDVI6c+MklrJTdk2hnBEV6uWoO08euQvAO2DZhpvQ
         dbJa+RbIFIatMU5TvfRet6KohxLn8dL2bII5WksOveWctnzbqljJbJTsHMKYHE8gHl0T
         /0s8SWIG4ksJ5D3aO6qBaowvX2uFC/q2n/PZlxCkPPEprvmRN8dANxPYmkTDhDLA3RAM
         u8ig==
X-Forwarded-Encrypted: i=1; AL+hErGTch03GjkwlodKRrTJ67oqbSnscpc4NlO+CKRTVpB76ikunvyIYv9k5t1Es7vtGRYTm0hSm3Sd+HglPwDCBw==@lists.infradead.org
X-Gm-Message-State: APuU4Z9sJb4XIXw+Rt0OfTjJ8q6mSbhvjvkLa8hkkpTYFXPn+8cRVR7m
	vSM7gusRGu8XhK+CmJzpuIg4vQqUyZ7nTnyCVvdLoL5NvJuoVmRebZLU
X-Gm-Gg: AZFdTZc4cB+r5zOUpPPJjl/5wScajIIGdGNcGJAYGEPhR3L1VkdsxWcoszFt4e4lZtO
	0dnS0yebDdOHwEaxGO8CShdmV88IpdIDDZQLasb8FDztkxKSDJ+0jh3s+WilmZMMGdCXUHFhLcs
	JPw07q1CC5yC+2Hte3wJQ7lFcjh4MYrTPsZvqH93Arj+NZ0f91uRVCkaehwaSgqkFlv8sHu8xUU
	23jOe46jvoXz5ccSXgjJpEm3TzsnyPZ3yLM3YXTs5LZpiZrsru1siq5mQflTBe7hyrnRP/iYqDA
	Usaq8eEjholJvRDFGERAzAb7x7C1L2axVOnHJo+Q/RZzWlLkC5TmPeSZHix3+Ws3MJCL3qsz2+l
	OCbdfrhLL6smo5xVXo6N+3tV5rlvknu/kALGez+FviQHd/iMQxQvgHphVTwac2ikZr5DLBf99ox
	geKV1OurgmyHXQGl0RybmziIY4u6af1hmSYThzYREyFctkqqhUWWwQf+ik/ePyYpYE7SrX9LfeX
	gK1ISEdMTXyd89BkqWtaUL5Mahrl/RuaKLkw1sD/+zpMMH4OHM8qS0Vvy7TPqgcmoIsX5HPiBR+
	Fkto0nC4z1lR4Kx3Zcg2LbsoMfilpW8iZJ1i
X-Received: by 2002:a05:701b:418f:20b0:185:b157:f271 with SMTP id a92af1059eb24-1b614eed82amr1152833c88.23.1796953871441;
        Thu, 10 Dec 2026 17:51:11 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm421005c88.13.2026.12.10.17.51.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:51:11 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH wireless-next 2/3] wifi: mt76: mt7996: encode disabled RTS threshold properly in MCU command
Date: Thu, 10 Dec 2026 17:51:00 -0800
Message-ID: <20261211015101.2961031-3-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211015101.2961031-1-yyh94306@gmail.com>
References: <20261211015101.2961031-1-yyh94306@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_175112_107603_CCDA5D0D 
X-CRM114-Status: UNSURE (   8.23  )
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

In mac80211/cfg80211, an RTS threshold of U32_MAX ((u32)-1) disables
RTS/CTS. mt7996_mcu_set_rts_thresh() forwarded len_thresh = U32_MAX
while keeping pkt_thresh = 0x2. Because the hardware packet-count
trigger remains active at 2 MPDUs, RTS/CTS stays enabled for every
A-MPDU of 2 or more MPDUs even when userspace explicitly sets
`rts off`.

When val == U32_MAX, pass MediaTek's firmware disable values
(len_thresh = 0xffffff and pkt_thresh = 0xff, which program the
23-bit length and 6-bit packet-count fields of BNx_WF_AGG_TOP_PCR1
to their disabled all-ones state 0x3f7fffff on MT7996). Leave finite
threshold values unchanged.

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 ...rs/net/wireless/mediatek/mt76/mt7996/mcu.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
index 73d107db..ffe6bbe1 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
@@ -5870,8 +5870,8 @@ int mt7996_mcu_set_rts_thresh(struct mt7996_phy *phy, u32 val)
 		.band_idx = phy->mt76->band_idx,
 		.tag = cpu_to_le16(UNI_BAND_CONFIG_RTS_THRESHOLD),
 		.len = cpu_to_le16(sizeof(req) - 4),
-		.len_thresh = cpu_to_le32(val),
-		.pkt_thresh = cpu_to_le32(0x2),
+		.len_thresh = cpu_to_le32(val == U32_MAX ? 0xffffff : val),
+		.pkt_thresh = cpu_to_le32(val == U32_MAX ? 0xff : 0x2),
 	};
 
 	return mt76_mcu_send_msg(&phy->dev->mt76, MCU_WM_UNI_CMD(BAND_CONFIG),
-- 
2.43.0


