Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B25E7606A337
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 02:55:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xb5z25to;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RIwqgDLh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BXgaNURNtTcR2WmCJat1nb2iF3Zx7O5xw+S47YFgfPQ=; b=Xb5z25toaI0Y4lODhc/8i+8T9w
	p2EYZWCS6WYSkC8kxW9+MjfcjSHZ9h3rjkptfFqrUiva/vObCTP9vFRr13eHKAN5yvVoskbnuYRvy
	0OPsU1iOz08IOhmwDFwUkKNk3r3aEJ5pl5h4+7F13qqJCbfWszmCuW+OGUZx4Vb07/5lOVQLlXipi
	OCk1AO3kSmn3Ia9hiJ0orBKj4uVRVh5V0GroTVHcVw7D20XOwdSpAngK/YIKlfSksI5Ajw6tgBO8u
	+qjjPBxueHort6zFJJVHB3XYoRznbFmi5vOLMo+yuOiNC7YkUbgPF+HS0l/Ysf/g9RG7VifWeguoe
	kgARPE9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeO7b-000000013xC-3NvN;
	Fri, 18 Dec 2026 02:55:03 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeO7Z-000000013v4-2CrA;
	Fri, 18 Dec 2026 02:55:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A96A061353;
	Fri, 18 Dec 2026 02:55:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797562500;
	b=TDLGQ44T/WCF1XCLk9n7RHaHfEij587tamR7kZBTq/WAruo9/Cg4379XptAdXBRnKzoy
	 aLbp4tnqvGBJZVRbamhFgQxneZAF1pkK8UapvLhWDTancBmYlrxxuW8Z5xtOnSesL6efU
	 ZKXZMp6QoXw3+IpACPG29dQKQJtHHL2y3k9s8Kc12crAepNc5AVwa1i8KBrodQHmNA4+u
	 t/4htAyeIvTMv7XSM68UzKDeMQv/EWzq/xeM0G4on6lQAuBqXi12Y4kGvQuDDF21Qd8mr
	 e4IDO1EVXBImdyFJKjEuZxhJsLAs0KcGDJ1/DpSYDCIuGuMSClZ57La2IF93Sax7lDA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797562500;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BXgaNURNtTcR2WmCJat1nb2iF3Zx7O5xw+S47YFgfPQ=;
	b=XmZWfFHyWET/XrWI/cf0XQm55u1ohIWIroYYiwa7cZKKWUnf7w1zlrFhplAID0lOTmJT
	 SQ1fT15AonKl08dg+FHdqDATfVmHKdH6TqTk4w0IzwkGFqQ0aJfJSyvkqlzY937eIGBYO
	 PyniIO875WKKxGE9+aUiDoqiLn/mcTP3gMmJCMXNoMkMrHZvJjxtEzLMekbWJT6/vjw1A
	 kGQ/Q2M947gdSaj6F4xFsdoDQLixVIWiuNfnEk46VP6IJ2STjBrUPjqAvqCh9DZUY4ft+
	 Mt9eLIkzoA9kLclWW5lNzngrFmYgJOUSiOKK3my4kDAunKojseHSPzQ43M/NHSZOO0w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 96CE11F000DA;
	Fri, 18 Dec 2026 02:54:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797562500;
	bh=BXgaNURNtTcR2WmCJat1nb2iF3Zx7O5xw+S47YFgfPQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RIwqgDLhVqvsxzLnjGVxIHGXasppKND5hg59Sw2q3XAS1N0JDBM50CtjFJ01kSdr0
	 LXQtGdHqizc7GDrYRoD9QzN/UNtx0ipvOK950KsVmXah/Gn1GpqZfrdYjjLjKZC1ug
	 IlYujzFquhgHdBTMHmjv+JKz32uGcoyM/evucCNHkpLBbEb+ijmsr+/6/SbOKFvToL
	 IXecE9jKTROwbOi0BkKzG4qQ5pcFk8Wa/FbdUoVUBqh9lSUUPZZHm16kbVTEU/gnSL
	 5Qn+fUa70ZK+mTfSKcO/b+P1kHSXDYXTy8JCZ95A2PPFTT6j/qZKB5KyjCojC8BT27
	 zzNkN+Rxf1j9Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2121C422B9;
	Fri, 18 Dec 2026 02:54:59 +0000 (UTC)
From: Minase Ray via B4 Relay <devnull+nemu1.2500.o.o.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 11:54:59 +0900
Subject: [PATCH v2 1/3] pinctrl: mediatek: mt7623: Fix pull settings of
 some MSDC pins
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-mt7623-sort-pull-tables-v2-1-c82592633af8@gmail.com>
References: <20261218-mt7623-sort-pull-tables-v2-0-c82592633af8@gmail.com>
In-Reply-To: <20261218-mt7623-sort-pull-tables-v2-0-c82592633af8@gmail.com>
To: Sean Wang <sean.wang@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Minase Ray <nemu1.2500.o.o@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797562498; l=5535;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=j8OyEXJv9r9nYj/55vj8bLWjkKggys2TNIEqXexBb9Y=;
 b=vXkkUMThFhU6AEkXDV8PsDU7zZ1BW/f+B2awSL+uog8f/KbCmbwqPM+tXW46OtE7drDHoMWGU
 kX5hY2/6vlLCZhoBkjhwIqaJK5EFRZ1KEhCN5mbNlmJq+Nf9x3uxWUd
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=
X-Endpoint-Received: by B4 Relay for nemu1.2500.o.o@gmail.com/20261215 with
 auth_id=1884
X-Original-From: Minase Ray <nemu1.2500.o.o@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: nemu1.2500.o.o@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Minase Ray <nemu1.2500.o.o@gmail.com>

Some entries of the PUPD, R1 and R0 tables point to the bits of another
pin or to another register:

- Pin 110 (MSDC1_DAT3) uses register 0xc60 instead of 0xd60.
- Pin 108 (MSDC1_DAT1) uses the bits of pin 109, with PUPD and R0
  swapped, and pin 109 (MSDC1_DAT2) uses the bits of pin 108.
- Pins 88 and 89 (MSDC2_DAT1 and DAT2) have the same problem in
  register 0xdc0.
- The R0 bit of pin 257 (MSDC0E_DAT0) is 5, which is the R1 bit of
  pin 256. It should be 2.

Each of these pins has its PUPD, R1 and R0 bits next to each other,
followed by its SMT bit. The SMT table of this driver has these
positions for the pins above, for example bits 7, 11 and 15 of 0xd60
for pins 108 to 110, and so does the datasheet, where MSDC0E is called
MSDC3. Correct the entries to match.

The entries of pins 88, 89 and 257 are used by the lookup today, so a
pull setting on one of these pins changes the bits of its neighbour.
The entries of pins 108 to 110 cannot be found by the lookup at the
moment, because the tables are not sorted by pin number. Fix them
before the tables are sorted, so that the sort does not make the wrong
bits take effect. The Sashiko AI review of an earlier version of the
sort pointed out the wrong register of pin 110.

No device tree in the kernel uses this driver, as mt7623.dtsi binds to
the MT2701 driver. The bug was not seen on a real board.

Found by code inspection with the help of Claude Code, which also
drafted the fix and this message. Only compile tested.

Fixes: e7507f57a93a ("pinctrl: mediatek: add MT7623 pinctrl driver based on generic pinctrl binding")
Link: https://sashiko.dev/#/patchset/20261218-mt7623-sort-pull-tables-v1-1-972332186dcd@gmail.com?part=1
Link: https://cdn.hackaday.io/files/1598986841076032/MT7623N_Public_Datasheet_for_Development_Board_v1.1.pdf # MT7623N datasheet, pages 208, 212 and 220
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
 drivers/pinctrl/mediatek/pinctrl-mt7623.c | 32 +++++++++++++++----------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/drivers/pinctrl/mediatek/pinctrl-mt7623.c b/drivers/pinctrl/mediatek/pinctrl-mt7623.c
index 26fa489db..bb8abefd6 100644
--- a/drivers/pinctrl/mediatek/pinctrl-mt7623.c
+++ b/drivers/pinctrl/mediatek/pinctrl-mt7623.c
@@ -288,15 +288,15 @@ static const struct mtk_pin_field_calc mt7623_pin_pupd_range[] = {
 	PIN_FIELD16(105, 105, 0xd40, 0x10, 8, 1),
 	PIN_FIELD16(106, 106, 0xd30, 0x10, 8, 1),
 	PIN_FIELD16(107, 107, 0xd60, 0x10, 0, 1),
-	PIN_FIELD16(108, 108, 0xd60, 0x10, 10, 1),
-	PIN_FIELD16(109, 109, 0xd60, 0x10, 4, 1),
-	PIN_FIELD16(110, 110, 0xc60, 0x10, 12, 1),
+	PIN_FIELD16(108, 108, 0xd60, 0x10, 4, 1),
+	PIN_FIELD16(109, 109, 0xd60, 0x10, 8, 1),
+	PIN_FIELD16(110, 110, 0xd60, 0x10, 12, 1),
 	/* MSDC1 */
 	PIN_FIELD16(85, 85, 0xda0, 0x10, 8, 1),
 	PIN_FIELD16(86, 86, 0xd90, 0x10, 8, 1),
 	PIN_FIELD16(87, 87, 0xdc0, 0x10, 0, 1),
-	PIN_FIELD16(88, 88, 0xdc0, 0x10, 10, 1),
-	PIN_FIELD16(89, 89, 0xdc0, 0x10, 4, 1),
+	PIN_FIELD16(88, 88, 0xdc0, 0x10, 4, 1),
+	PIN_FIELD16(89, 89, 0xdc0, 0x10, 8, 1),
 	PIN_FIELD16(90, 90, 0xdc0, 0x10, 12, 1),
 	/* MSDC0E */
 	PIN_FIELD16(249, 249, 0x140, 0x10, 0, 1),
@@ -330,15 +330,15 @@ static const struct mtk_pin_field_calc mt7623_pin_r1_range[] = {
 	PIN_FIELD16(105, 105, 0xd40, 0x10, 9, 1),
 	PIN_FIELD16(106, 106, 0xd30, 0x10, 9, 1),
 	PIN_FIELD16(107, 107, 0xd60, 0x10, 1, 1),
-	PIN_FIELD16(108, 108, 0xd60, 0x10, 9, 1),
-	PIN_FIELD16(109, 109, 0xd60, 0x10, 5, 1),
-	PIN_FIELD16(110, 110, 0xc60, 0x10, 13, 1),
+	PIN_FIELD16(108, 108, 0xd60, 0x10, 5, 1),
+	PIN_FIELD16(109, 109, 0xd60, 0x10, 9, 1),
+	PIN_FIELD16(110, 110, 0xd60, 0x10, 13, 1),
 	/* MSDC2 */
 	PIN_FIELD16(85, 85, 0xda0, 0x10, 9, 1),
 	PIN_FIELD16(86, 86, 0xd90, 0x10, 9, 1),
 	PIN_FIELD16(87, 87, 0xdc0, 0x10, 1, 1),
-	PIN_FIELD16(88, 88, 0xdc0, 0x10, 9, 1),
-	PIN_FIELD16(89, 89, 0xdc0, 0x10, 5, 1),
+	PIN_FIELD16(88, 88, 0xdc0, 0x10, 5, 1),
+	PIN_FIELD16(89, 89, 0xdc0, 0x10, 9, 1),
 	PIN_FIELD16(90, 90, 0xdc0, 0x10, 13, 1),
 	/* MSDC0E */
 	PIN_FIELD16(249, 249, 0x140, 0x10, 1, 1),
@@ -372,15 +372,15 @@ static const struct mtk_pin_field_calc mt7623_pin_r0_range[] = {
 	PIN_FIELD16(105, 105, 0xd40, 0x10, 10, 1),
 	PIN_FIELD16(106, 106, 0xd30, 0x10, 10, 1),
 	PIN_FIELD16(107, 107, 0xd60, 0x10, 2, 1),
-	PIN_FIELD16(108, 108, 0xd60, 0x10, 8, 1),
-	PIN_FIELD16(109, 109, 0xd60, 0x10, 6, 1),
-	PIN_FIELD16(110, 110, 0xc60, 0x10, 14, 1),
+	PIN_FIELD16(108, 108, 0xd60, 0x10, 6, 1),
+	PIN_FIELD16(109, 109, 0xd60, 0x10, 10, 1),
+	PIN_FIELD16(110, 110, 0xd60, 0x10, 14, 1),
 	/* MSDC2 */
 	PIN_FIELD16(85, 85, 0xda0, 0x10, 10, 1),
 	PIN_FIELD16(86, 86, 0xd90, 0x10, 10, 1),
 	PIN_FIELD16(87, 87, 0xdc0, 0x10, 2, 1),
-	PIN_FIELD16(88, 88, 0xdc0, 0x10, 8, 1),
-	PIN_FIELD16(89, 89, 0xdc0, 0x10, 6, 1),
+	PIN_FIELD16(88, 88, 0xdc0, 0x10, 6, 1),
+	PIN_FIELD16(89, 89, 0xdc0, 0x10, 10, 1),
 	PIN_FIELD16(90, 90, 0xdc0, 0x10, 14, 1),
 	/* MSDC0E */
 	PIN_FIELD16(249, 249, 0x140, 0x10, 2, 1),
@@ -391,7 +391,7 @@ static const struct mtk_pin_field_calc mt7623_pin_r0_range[] = {
 	PIN_FIELD16(254, 254, 0xf40, 0x10, 14, 1),
 	PIN_FIELD16(255, 255, 0xf40, 0x10, 10, 1),
 	PIN_FIELD16(256, 256, 0xf40, 0x10, 6, 1),
-	PIN_FIELD16(257, 257, 0xf40, 0x10, 5, 1),
+	PIN_FIELD16(257, 257, 0xf40, 0x10, 2, 1),
 	PIN_FIELD16(258, 258, 0xcb0, 0x10, 10, 1),
 	PIN_FIELD16(259, 259, 0xc90, 0x10, 10, 1),
 	PIN_FIELD16(261, 261, 0x140, 0x10, 10, 1),

-- 
2.53.0



