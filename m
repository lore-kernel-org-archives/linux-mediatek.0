Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35441606A325
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rbRSpbGI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y46alVK4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rGdtAUYNrlqAQcuPirVSJ0tEgkvFui7+57Y+1Lsv0Hw=; b=rbRSpbGIegEceLDyyMl3YcXDqE
	XIW/i1XGCRS4eRrblb895LolQL3pvjPHGoj9A8otMK4mIdFhH5ZYnuUEvKHcN6vU7FAyu5SIP2cUp
	vIbAQHlHFaC6Omdx9DOEuoaFG04R3Qa62ik9YgjwgGRCpqCSxYG8iVB9eHeA1BEs53pzp4ghKCdf3
	+DT4FcREOR5sGMXcbNcev7uMm4aL+/pjVvTPrL3cb7adYQUEqpaQO/EURnH05vXU7POUG0agl4ULn
	ij5re3SqkHlSyF7wd229apqkoghSZNNtcUMDLFRij177MLK0ufQfhS5w0S0NHlITDqV8XIaMW/+zV
	bJTL1aNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpm2-0000000H31U-2P6i;
	Fri, 11 Dec 2026 01:50:14 +0000
Received: from mail-dl1-x122d.google.com ([2607:f8b0:4864:20::122d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbplz-0000000H30n-2jnn
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:50:12 +0000
Received: by mail-dl1-x122d.google.com with SMTP id a92af1059eb24-1a3c08d6928so210440c88.0
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:50:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953811; x=1797558611; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rGdtAUYNrlqAQcuPirVSJ0tEgkvFui7+57Y+1Lsv0Hw=;
        b=Y46alVK4kFf01hr+gVfdIU5fHGBOpmslBXywASBHnu7BlTU0/O/uPNE++nLb/+pt5e
         /qYyapYwf67o/EO4gt3HKvLw1HJU/URdxeqkY+Husrdi/PJl7uuOSM6gZ2uCTaO4lZ0b
         wUGAhAqaIYsiTJFrNVqzhMfesOJCt7c8qoosX7jCtHviGQD/e6luIt8+EbBQcLOWvhUi
         XPGYjiOFrn4dz1pmYi3/dVp9uTgAZREozz50zR92eXZr2F2+UHWoJqYP1OqVXx/tYu4Z
         S2UkeGAlC6mP8tJbw6iBp8C5tmrt6HYW8WXJ6Iq6lhD6FlLRd7rF0h4KxY/4cJEv+JOT
         L8Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953811; x=1797558611;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rGdtAUYNrlqAQcuPirVSJ0tEgkvFui7+57Y+1Lsv0Hw=;
        b=EtJZzupeajSFJqK9SpWjYQ49ZuFs5xiq5v4tVkYpOMR01yNRozpAOqwobwWR5CS3wJ
         W+GZ8os4XY3AePZ+BHXbutE+bXEp94dS7mmV8vw/HuYCLLk6UzfXIpNpf1nWfMJkfIkP
         Xa3aCJB2la4/x1CS9w56t6iV3eiDYBOSpUa3QBWTrGqUfe0CB35+oX23n5XiA6wfpQOV
         6D8S7f6P6XCGYzxRMU/cykjgJ2Shmz+tsWu+MeZB73A6DOPCLW2P4kASXmc0ekh7EURe
         kbnLQQmfNQ6JMa/Mb/Vi0Ugm3uhgnALtvE5y/wQ49CSPBxBtbINEDJLo+UKChMUhk7k+
         vSRw==
X-Forwarded-Encrypted: i=1; AL+hErHmjpyY3BV5eArmFDSY6yX5M8U5HQQLWqhZjB4AKltVpwpQtNJxDalovaWNDv8zbIvvNeXgS8zugf+3VgwA5A==@lists.infradead.org
X-Gm-Message-State: AB4q+uFcdw7i/QUZ5ERW9iPiGxbDCTf0O1GwjmtaQU52vCwmtKUH6Zoh
	Uqj0YBqMdnFvVB2mrsIG2p3X7nB0ReoXdf8DFwOSh2Ssaeyr4kZM98Dt
X-Gm-Gg: AZFdTZe2o+S9lAAftS/vmzgwyJhy769WGTOA96OjLjEGZJFJcm7OWQhU5kQ8wvPMiLm
	96YahBipAY32sqfyLRy4AqvIEbi82usXDK16QUAT9OpU5xnbXLAMfICL39QEkp5Yw12e9ayWZ9Y
	21ymzITdWx3rVGtKcRAlty15qw/5YOjw5KopRSVzjewyUIS3AvUIWYmJh+LDwkj6/ZGnmfMIdmj
	MnaLUESL1qUfBPveUypSHg6CJ8jRNtv8LqQiyqkTlPmT8FnRJU+PNGI9+pjb6rHTebqunFVjYFY
	N8+KzrY2s4Zsy4Nn3S6TuTADF+pmOBPST9AlvQhJoiF8NN9TwYXQIFKnLyNkK6txDrANFatL0ty
	TQToAcWEAFcb8Ove3k7H2uVyPRHc33f3cTTaSY9B6w0xZ3V3hfGmzAAksNvyptcuq1j/IsepS8S
	x88DtUeYUsR8HPSJaSa7B1pnEbk0qn2zX9C3kxBxsehkIVp3ONi8j9Pm/SYKz3Gu/9Ul/CdaxYa
	JkSY6HBlB+tL29td0YaPHL95f/v/Z+p6FrqKNol51ObIlJWTQpueyURIlKJmbo2GIf1Q7gFikgo
	L7Xg80RWdmTTdqFRKO8j9xtxakpU9a7pm5R9
X-Received: by 2002:a05:7300:5346:b0:389:cc12:c59b with SMTP id 5a478bee46e88-389e3652b89mr1153088eec.24.1796953810570;
        Thu, 10 Dec 2026 17:50:10 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77b8d7bsm393213eec.23.2026.12.10.17.50.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:50:10 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: mt76: mt7915: validate bandwidth before shift loop in fixed_rate
Date: Thu, 10 Dec 2026 17:50:05 -0800
Message-ID: <20261211015005.2959184-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_175011_694763_F47A478D 
X-CRM114-Status: UNSURE (   9.32  )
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mt7915_sta_fixed_rate_set() parses phy.bw with %hhu and loops
`for (i = 0; i <= phy.bw; i++)` with a u8 loop counter `i`. Passing 255
wraps `i` infinitely, and any value above CMD_CBW_160MHZ (3) shifts `gi`
and `he_ltf` past their valid bit widths.

Read the complete bandwidth token into a full-line buffer (%99s, so an
overlong token cannot be split into the next conversion), validate it
with kstrtouint() against CMD_CBW_160MHZ, and return -EINVAL on invalid
values while preserving the existing incomplete-input RATE_PARAM_AUTO
behavior.

Fixes: 9a93364d6595 ("mt76: mt7915: rework debugfs fixed-rate knob")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7915/debugfs.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/debugfs.c b/drivers/net/wireless/mediatek/mt76/mt7915/debugfs.c
index 14a800b..90a83bd 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/debugfs.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/debugfs.c
@@ -1376,9 +1376,9 @@ static ssize_t mt7915_sta_fixed_rate_set(struct file *file,
 	struct mt7915_dev *dev = msta->vif->phy->dev;
 	struct ieee80211_vif *vif;
 	struct sta_phy phy = {};
-	char buf[100];
+	char buf[100], bw_str[sizeof(buf)];
 	int ret;
-	u32 field;
+	u32 field, bw;
 	u8 i, gi, he_ltf;
 
 	if (count >= sizeof(buf))
@@ -1401,8 +1401,8 @@ static ssize_t mt7915_sta_fixed_rate_set(struct file *file,
 	 * stbc - off: 0, on: 1
 	 * he_ltf - 1xltf: 0, 2xltf: 1, 4xltf: 2
 	 */
-	if (sscanf(buf, "%hhu %hhu %hhu %hhu %hhu %hhu %hhu %hhu",
-		   &phy.type, &phy.bw, &phy.nss, &phy.mcs, &gi,
+	if (sscanf(buf, "%hhu %99s %hhu %hhu %hhu %hhu %hhu %hhu",
+		   &phy.type, bw_str, &phy.nss, &phy.mcs, &gi,
 		   &phy.ldpc, &phy.stbc, &he_ltf) != 8) {
 		dev_warn(dev->mt76.dev,
 			 "format: Mode BW NSS MCS (HE)GI LDPC STBC HE_LTF\n");
@@ -1410,6 +1410,10 @@ static ssize_t mt7915_sta_fixed_rate_set(struct file *file,
 		goto out;
 	}
 
+	if (kstrtouint(bw_str, 10, &bw) || bw > CMD_CBW_160MHZ)
+		return -EINVAL;
+
+	phy.bw = bw;
 	phy.ldpc = (phy.bw || phy.ldpc) * GENMASK(2, 0);
 	for (i = 0; i <= phy.bw; i++) {
 		phy.sgi |= gi << (i << sta->deflink.he_cap.has_he);
-- 
2.43.0


