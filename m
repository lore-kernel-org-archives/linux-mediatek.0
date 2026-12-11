Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4425A606A31D
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:50:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SQUX8/jw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lOWwXMLT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=DE1C2mo+NtbKJm9ioteURhteA8nKe+0iyLzhy/BJYiA=; b=SQUX8/jwNSEchO3LwJaQgAAtXK
	3XSV0fpkQj/0cnmVNl4z7H7wrn1VXuzET+5TbFIiT2RWcPtE9aHBGv4FeheFJtb5My8u8KnbwmemR
	GQ+YnM5tT0WCGqgrXXnaGVH1pW8sc2zZLKJeXKAxJhFg+IczdC3LwNE98kxrC9HnIXcQd+VwDbXOa
	9Ys3rqIDTOrbi7eC1hJRAH2S1vQz7bfJO3C2vsBTKOP2JWC0P2buRVdYNkYh9uqQzEhtj/nxWxFj5
	EidwQNPIOViVOD1SZi1VKhRVuhWg9QRuivEVwl66lqJLZ5k9/aKKBqIb9S+GOv6UayrDnrb3Wkmcz
	0sbv4c/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpm6-0000000H33N-4Ani;
	Fri, 11 Dec 2026 01:50:18 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpm5-0000000H32K-056E
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:50:18 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-38431138772so293124eec.1
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953816; x=1797558616; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DE1C2mo+NtbKJm9ioteURhteA8nKe+0iyLzhy/BJYiA=;
        b=lOWwXMLTJ6Ic0PjFEZyB1FZQF9aYYAaIzep7gS2gC1wTlQBTvPRO4OkdhCA1xzwi/S
         ShXsa+vUKfGSOpPXjKdEbCzM2N1SQZ/Jf/fVMhs/CpXFul77BdWQSYWlFI1/p5WlzCq1
         +kGQYgdX8Grg0kTX6EshTxSmtgCJTgjGoPgMeLLMVk9CnpZATMDsjcpV9YU8J8fNxXfN
         cFdDQMUolbfMsjfUmi66B3xPjtAU2kWPgcmHGq06OtPHsD9AcgZFz+kVM7HwpjzrI0Xa
         x+TqszrA/0iVMVRyHgbtHGAaE4QN3mg9AQfeZtHa9ocPvzHvogzIlDoHSy8dpYa2mPtg
         dSwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953816; x=1797558616;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DE1C2mo+NtbKJm9ioteURhteA8nKe+0iyLzhy/BJYiA=;
        b=XWvkNktTtzln/oDQFv79E8I/4Fj4mcfAawX3yOYPdAmADgiqlMN9g/yVVy23R8jN7Z
         VCV8UQFkAa1TgLdZSfK4+TquVjYIyfaFjgj4wfs/ofb/WNKwBA08402GudchqQFXj9Oy
         E3cXdEjOppf9XdQ3Iwux821HGqQYUIrCegMPn6tsIccwTk3uWBSlEcoeiSNS8IMl+XD/
         +mYQ189XU/Cf6ILgbaUPt1HXPpl4xeHsofc6Bg8mYARMY0MHvzHBpks2hkOLqhQz+baG
         m8g6qXghJbLvqYnv3kMvjXGh2HX5HVu97pWKa8G+CciiK1nFS2YKrVnrMjztfoM5e+6R
         GBNA==
X-Forwarded-Encrypted: i=1; AL+hErEXAABPtcLQ44v2Or5tgglV4aYiCYy+fpvrPnMlcPjSHlT+egs4TZuCcnIsBbWXZlgDX5WCHl1a2nJ1ZBa+9Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uGlGHk+Hq6fHVQGT3Sp8H59KIsAQOXHuWGtnD5erDbnhRlTw3/B
	36990f+BYnNzeAhNEEzA0s3pktYVG50NCWV+TqfOf1vcwOqTR9QsZ3gG
X-Gm-Gg: AZFdTZeDjaYennUhNALMJGDUHLuPeYHzCgg0d+Yrvz6Z9FK+/Bk+qvO4yrI8U033+Wg
	QDE8P160YTdX1JnLfl83WAjdqpvhBXqwUOzI2jsB7p0LQdTOv+zaZmROt125DwaHfyhI+fJKqei
	pdDSyGrUBl3TwQLwJmxZQot/0f3zq0PI08oH6PPsc3hx1QGsd5I9dgoRLN2uVdczgKWwIoNsBn+
	3Y3Dm7n/TnZpjvchHNPTCE79Ihc7V3RP25PRpBH8c2jb8zvPH48eg/BBhd1w8crmef0Q18+o8Da
	VZGxYjoe7P2SNjpHN1twPo7++BFiFWLA0Fly+WCuiHFI7iIUJwy2IbhkMBbS9m5TrHGQzlAylW0
	3fqCmN8A5Y7ji+1I8Juz6TIKQRmRVgGId9QqOIUG84DBSplOAhOJH4mfEON+TY60zEGx8AlS5MU
	kMfiss7QnQ7rbDtS+UYmXM8Pr1/qw9k4qimXH26SGNxmYQjMmDmnXq/0JnvB51cQxhRpK47Vlt0
	bnZ0Mo9ruz6R1J5vPEwtwnc7hpeIMhWv5167Fp0hmsoRgE95AeUvsshKuy1yadmR11arRwaX3Go
	sU5x4WBdf93AEo1y0w+RZxtjrAiOjQJvwera
X-Received: by 2002:a05:7300:4306:b0:386:319b:fb0f with SMTP id 5a478bee46e88-389e36af8aemr1095704eec.38.1796953816176;
        Thu, 10 Dec 2026 17:50:16 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77f1be4sm389445eec.27.2026.12.10.17.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:50:15 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: mt76: mt7996: bound short firmware log events before parsing
Date: Thu, 10 Dec 2026 17:50:11 -0800
Message-ID: <20261211015011.2959371-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_175017_058216_FF0DA094 
X-CRM114-Status: GOOD (  11.87  )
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

mt7996_mcu_rx_log_message() only validates sizeof(*rxd) + 4 + sizeof(*tlv)
for unified firmware log events, then advances four more bytes past the
TLV header when computing data and len. A truncated event between those
two lengths yields a negative len passed to %.*s and
mt7996_debugfs_rx_log(). Likewise, mt7996_debugfs_rx_log() reads a 4-byte
magic without checking len >= sizeof(u32), and fragmented skbs can leave
header or log bytes outside the linear area.

Linearize the log event skb once with skb_linearize(), validate the full
4-byte post-TLV offset, and check len < (int)sizeof(u32) before reading
FW_BIN_LOG_MAGIC.

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c | 2 +-
 drivers/net/wireless/mediatek/mt76/mt7996/mcu.c     | 8 ++++++--
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c b/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c
index a39ceba..3019726 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c
@@ -1036,7 +1036,7 @@ void mt7996_debugfs_rx_fw_monitor(struct mt7996_dev *dev, const void *data, int
 
 bool mt7996_debugfs_rx_log(struct mt7996_dev *dev, const void *data, int len)
 {
-	if (get_unaligned_le32(data) != FW_BIN_LOG_MAGIC)
+	if (len < (int)sizeof(u32) || get_unaligned_le32(data) != FW_BIN_LOG_MAGIC)
 		return false;
 
 	if (dev->relay_fwlog)
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
index 73d107d..a934428 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
@@ -682,21 +682,25 @@ static void
 mt7996_mcu_rx_log_message(struct mt7996_dev *dev, struct sk_buff *skb)
 {
 #define UNI_EVENT_FW_LOG_FORMAT 0
-	struct mt7996_mcu_rxd *rxd = (struct mt7996_mcu_rxd *)skb->data;
+	struct mt7996_mcu_rxd *rxd;
 	const char *data, *type;
 	struct tlv *tlv;
 	int len;
 
+	if (skb_linearize(skb))
+		return;
+
 	if (skb->len < sizeof(*rxd))
 		return;
 
+	rxd = (struct mt7996_mcu_rxd *)skb->data;
 	if (!(rxd->option & MCU_UNI_CMD_EVENT)) {
 		data = (char *)&rxd[1];
 		len = skb->len - sizeof(*rxd);
 		goto out;
 	}
 
-	if (skb->len < sizeof(*rxd) + 4 + sizeof(*tlv))
+	if (skb->len < sizeof(*rxd) + 4 + sizeof(*tlv) + 4)
 		return;
 
 	tlv = (struct tlv *)((char *)&rxd[1] + 4);
-- 
2.43.0


