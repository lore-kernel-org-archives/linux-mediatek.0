Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7B4C606A688
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 18:14:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PAK6NeSH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HnaRVfrP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=TS/7mXU0DFm4j2x5PTtGcmX3JJ1nIjPA39DuXFn+1gk=; b=PAK6NeSHaGx2yefww6J4aNFbiA
	SZnbnCNjjbp4M0JsWLUAp6EQnM6xEmLY6ASBVw9XjICKqy3wryYHYjmalqcDoT2wsuK1YruXVs/f5
	kbp8K32GhFbs1RpvWGVLwNWwRb4UK4ZvnT5rZXLtjfhND7h0K2yCzGiqAkQeuYwcxgIIW7iRH72Wz
	ncUcD06of9uJ2ErIyWlKaS0KSb8C/ZUApssmKgVkqFnfzY1YAGtduQZeE7L9hK3TQAhPczJI7u1Rx
	7wJCQa+dn7okHf6nOrdWErTzr9t4joeYsHoExh/JlOGowUOdGEdmyZP2wcZu2HZPS2i6BgfPPAabr
	GAwhKbHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG0G-000000002t2-1jl0;
	Thu, 17 Dec 2026 18:14:56 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG0F-000000002sh-2Hmn;
	Thu, 17 Dec 2026 18:14:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E2F0B4416E;
	Thu, 17 Dec 2026 18:14:54 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797531294;
	b=XM7bsrSmVWQZMujvVusNSYgRfIW99P2nDDjipgDyMDH3C9/541yo2dtF62+p9kwyglkn
	 FLW6wqTxvHtvpGfHNmTm/+LAzpuSNASdLteQvgc33DpKWXlhorpfrfIpT+S1DmMxaaYm4
	 sH467ZxzfQkPAvYrrG+f5B8kpnfDlBNVjWPIbHJ83F9oGMmPHTCw28A9pKnDEJp7ig3fd
	 7X2VUuaMfqrYXUzadIv8yR+ch6AU8Gv3ON2FuzqyZgZrpEHAN5oJsMWkFMdaREwl3s7Wh
	 OiV1KD0sxdKjHjebuIlscu2OIECnjBfeP80jl4a7Qpa36KqBy4Klyo/Osl8gdxTTkVQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797531294;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TS/7mXU0DFm4j2x5PTtGcmX3JJ1nIjPA39DuXFn+1gk=;
	b=NKfSHRbsreDpDxznKmFelf/7wvAv34D2abULgPdCbNm3X67fPlNWbP5Q/EJa1a4QDiv4
	 JHVLdLr+FDWNuEn59JtPnBdvWTYrc/ujlk3GdvNRhlWQaEAtVXPMoPpH6Ajvb0AxgqUIf
	 lGAaGhOJOi5WIPKRATxQOth9qA47OuZ0DQOmKVZ46CHv19g5hkhAvLt19KCYAFZv6UPqg
	 m8VOenpZo3XokR3tnyNP49j6SBjzT974nIsEnSecYfsI+Zjcw84YozOc96HDc5Yu2APwv
	 VIPpjdMTzUfUKyFFVTVWxrV1MNKbe8j37Xg5lQcR/fW9DJkmxeJprGGHp/hEnZbW48w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2973B1F000DD;
	Thu, 17 Dec 2026 18:14:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531294;
	bh=TS/7mXU0DFm4j2x5PTtGcmX3JJ1nIjPA39DuXFn+1gk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=HnaRVfrPpb/DeHZlWWu9RFhxTdfjqB9R8O8XGh5MSEDbzeTkuRgKEH9EBnbC2uk9C
	 O76zqjRTyJL+vFm/fgMaXR8urD/csX+fo1DpAJ2TmED2R7hqTUH7+dmZak7D+DG9xJ
	 j7AuGS8Q6zsNQFa2miB9EDUxYtjPLVh8SjqsQKw3/b3zwxR+/sODwYkwa5JxzXHFo0
	 fiKFE+wmI/ksaziU5CDW1xWkiofozD/ZBj06+oMDb7MQ6L8hRsnN5hRZ6qr1n4vYoo
	 bS3FXod7+q690nIfF3h9PbLnJJmdNILmvnW8il9yxVERY76BOecqbyPC6q52w/ZH4g
	 xvF+TfbeVVPpQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AF0BF411A7;
	Thu, 17 Dec 2026 18:14:53 +0000 (UTC)
From: Minase Ray via B4 Relay <devnull+nemu1.2500.o.o.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 03:14:54 +0900
Subject: [PATCH] pinctrl: mediatek: mt7623: Sort the PUPD, R0 and R1 tables
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-mt7623-sort-pull-tables-v1-1-972332186dcd@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBA0auQWTtJO0REr2JYlHbAMRVIpxATw
 t2tunyL/3dQTsIKt2qHxJuozFOBPVXgH24aGSUUAxlqLNkWX/nSUI06p4zLGiNm10dW5DO5YIP
 xrblCqZfEg7x/53v3t679k33+7uA4Ph876cF7AAAA
X-Change-ID: 20261218-mt7623-sort-pull-tables-e52ad1d0c809
To: Sean Wang <sean.wang@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Minase Ray <nemu1.2500.o.o@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797531293; l=6738;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=ertVcDqpPGndjBOROeAcQAoaYHxQ7gbediBouf934P4=;
 b=L6xKyvj1WTkw27dyhZOo0uisPBoMDdQenrRPh2PvCFMrirw5EXVGCYcCWXei5PGSMrfcUQvGB
 rvOFXMZXn57AiV4wH4o7NfrAwOSlpU1rI8C2T9aOMi+7HMQ16FwC5wF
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Minase Ray <nemu1.2500.o.o@gmail.com>

mtk_hw_pin_field_lookup() uses a binary search since commit 3de7deefce69
("pinctrl: mediatek: Check gpio pin number and use binary search in
mtk_hw_pin_field_lookup()"), so the tables must be sorted by pin number.
The PUPD, R0 and R1 tables of MT7623 are not, and the lookup has failed
for pins 105 to 121 since then.

mtk_pinconf_adv_pull_set() ignores the error, so the
mediatek,pull-up-adv and mediatek,pull-down-adv properties silently have
no effect on these pins.

Sort the tables. Also fix the comment of the MSDC2 pins in the PUPD
table. No entry is changed.

No device tree in the kernel uses this driver, as mt7623.dtsi binds to
the MT2701 driver. The bug was not seen on a real board.

Found by code inspection with the help of Claude Code, which also
drafted the fix and this message. Only compile tested.

Fixes: 3de7deefce69 ("pinctrl: mediatek: Check gpio pin number and use binary search in mtk_hw_pin_field_lookup()")
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
 drivers/pinctrl/mediatek/pinctrl-mt7623.c | 84 +++++++++++++++----------------
 1 file changed, 42 insertions(+), 42 deletions(-)

diff --git a/drivers/pinctrl/mediatek/pinctrl-mt7623.c b/drivers/pinctrl/mediatek/pinctrl-mt7623.c
index 26fa489db..c2f89729a 100644
--- a/drivers/pinctrl/mediatek/pinctrl-mt7623.c
+++ b/drivers/pinctrl/mediatek/pinctrl-mt7623.c
@@ -272,6 +272,20 @@ static const struct mtk_pin_field_calc mt7623_pin_tdsel_range[] = {
 };
 
 static const struct mtk_pin_field_calc mt7623_pin_pupd_range[] = {
+	/* MSDC2 */
+	PIN_FIELD16(85, 85, 0xda0, 0x10, 8, 1),
+	PIN_FIELD16(86, 86, 0xd90, 0x10, 8, 1),
+	PIN_FIELD16(87, 87, 0xdc0, 0x10, 0, 1),
+	PIN_FIELD16(88, 88, 0xdc0, 0x10, 10, 1),
+	PIN_FIELD16(89, 89, 0xdc0, 0x10, 4, 1),
+	PIN_FIELD16(90, 90, 0xdc0, 0x10, 12, 1),
+	/* MSDC1 */
+	PIN_FIELD16(105, 105, 0xd40, 0x10, 8, 1),
+	PIN_FIELD16(106, 106, 0xd30, 0x10, 8, 1),
+	PIN_FIELD16(107, 107, 0xd60, 0x10, 0, 1),
+	PIN_FIELD16(108, 108, 0xd60, 0x10, 10, 1),
+	PIN_FIELD16(109, 109, 0xd60, 0x10, 4, 1),
+	PIN_FIELD16(110, 110, 0xc60, 0x10, 12, 1),
 	/* MSDC0 */
 	PIN_FIELD16(111, 111, 0xd00, 0x10, 12, 1),
 	PIN_FIELD16(112, 112, 0xd00, 0x10, 8, 1),
@@ -284,20 +298,6 @@ static const struct mtk_pin_field_calc mt7623_pin_pupd_range[] = {
 	PIN_FIELD16(119, 119, 0xcf0, 0x10, 8, 1),
 	PIN_FIELD16(120, 120, 0xcf0, 0x10, 4, 1),
 	PIN_FIELD16(121, 121, 0xcf0, 0x10, 0, 1),
-	/* MSDC1 */
-	PIN_FIELD16(105, 105, 0xd40, 0x10, 8, 1),
-	PIN_FIELD16(106, 106, 0xd30, 0x10, 8, 1),
-	PIN_FIELD16(107, 107, 0xd60, 0x10, 0, 1),
-	PIN_FIELD16(108, 108, 0xd60, 0x10, 10, 1),
-	PIN_FIELD16(109, 109, 0xd60, 0x10, 4, 1),
-	PIN_FIELD16(110, 110, 0xc60, 0x10, 12, 1),
-	/* MSDC1 */
-	PIN_FIELD16(85, 85, 0xda0, 0x10, 8, 1),
-	PIN_FIELD16(86, 86, 0xd90, 0x10, 8, 1),
-	PIN_FIELD16(87, 87, 0xdc0, 0x10, 0, 1),
-	PIN_FIELD16(88, 88, 0xdc0, 0x10, 10, 1),
-	PIN_FIELD16(89, 89, 0xdc0, 0x10, 4, 1),
-	PIN_FIELD16(90, 90, 0xdc0, 0x10, 12, 1),
 	/* MSDC0E */
 	PIN_FIELD16(249, 249, 0x140, 0x10, 0, 1),
 	PIN_FIELD16(250, 250, 0x130, 0x10, 12, 1),
@@ -314,6 +314,20 @@ static const struct mtk_pin_field_calc mt7623_pin_pupd_range[] = {
 };
 
 static const struct mtk_pin_field_calc mt7623_pin_r1_range[] = {
+	/* MSDC2 */
+	PIN_FIELD16(85, 85, 0xda0, 0x10, 9, 1),
+	PIN_FIELD16(86, 86, 0xd90, 0x10, 9, 1),
+	PIN_FIELD16(87, 87, 0xdc0, 0x10, 1, 1),
+	PIN_FIELD16(88, 88, 0xdc0, 0x10, 9, 1),
+	PIN_FIELD16(89, 89, 0xdc0, 0x10, 5, 1),
+	PIN_FIELD16(90, 90, 0xdc0, 0x10, 13, 1),
+	/* MSDC1 */
+	PIN_FIELD16(105, 105, 0xd40, 0x10, 9, 1),
+	PIN_FIELD16(106, 106, 0xd30, 0x10, 9, 1),
+	PIN_FIELD16(107, 107, 0xd60, 0x10, 1, 1),
+	PIN_FIELD16(108, 108, 0xd60, 0x10, 9, 1),
+	PIN_FIELD16(109, 109, 0xd60, 0x10, 5, 1),
+	PIN_FIELD16(110, 110, 0xc60, 0x10, 13, 1),
 	/* MSDC0 */
 	PIN_FIELD16(111, 111, 0xd00, 0x10, 13, 1),
 	PIN_FIELD16(112, 112, 0xd00, 0x10, 9, 1),
@@ -326,20 +340,6 @@ static const struct mtk_pin_field_calc mt7623_pin_r1_range[] = {
 	PIN_FIELD16(119, 119, 0xcf0, 0x10, 9, 1),
 	PIN_FIELD16(120, 120, 0xcf0, 0x10, 5, 1),
 	PIN_FIELD16(121, 121, 0xcf0, 0x10, 1, 1),
-	/* MSDC1 */
-	PIN_FIELD16(105, 105, 0xd40, 0x10, 9, 1),
-	PIN_FIELD16(106, 106, 0xd30, 0x10, 9, 1),
-	PIN_FIELD16(107, 107, 0xd60, 0x10, 1, 1),
-	PIN_FIELD16(108, 108, 0xd60, 0x10, 9, 1),
-	PIN_FIELD16(109, 109, 0xd60, 0x10, 5, 1),
-	PIN_FIELD16(110, 110, 0xc60, 0x10, 13, 1),
-	/* MSDC2 */
-	PIN_FIELD16(85, 85, 0xda0, 0x10, 9, 1),
-	PIN_FIELD16(86, 86, 0xd90, 0x10, 9, 1),
-	PIN_FIELD16(87, 87, 0xdc0, 0x10, 1, 1),
-	PIN_FIELD16(88, 88, 0xdc0, 0x10, 9, 1),
-	PIN_FIELD16(89, 89, 0xdc0, 0x10, 5, 1),
-	PIN_FIELD16(90, 90, 0xdc0, 0x10, 13, 1),
 	/* MSDC0E */
 	PIN_FIELD16(249, 249, 0x140, 0x10, 1, 1),
 	PIN_FIELD16(250, 250, 0x130, 0x10, 13, 1),
@@ -356,6 +356,20 @@ static const struct mtk_pin_field_calc mt7623_pin_r1_range[] = {
 };
 
 static const struct mtk_pin_field_calc mt7623_pin_r0_range[] = {
+	/* MSDC2 */
+	PIN_FIELD16(85, 85, 0xda0, 0x10, 10, 1),
+	PIN_FIELD16(86, 86, 0xd90, 0x10, 10, 1),
+	PIN_FIELD16(87, 87, 0xdc0, 0x10, 2, 1),
+	PIN_FIELD16(88, 88, 0xdc0, 0x10, 8, 1),
+	PIN_FIELD16(89, 89, 0xdc0, 0x10, 6, 1),
+	PIN_FIELD16(90, 90, 0xdc0, 0x10, 14, 1),
+	/* MSDC1 */
+	PIN_FIELD16(105, 105, 0xd40, 0x10, 10, 1),
+	PIN_FIELD16(106, 106, 0xd30, 0x10, 10, 1),
+	PIN_FIELD16(107, 107, 0xd60, 0x10, 2, 1),
+	PIN_FIELD16(108, 108, 0xd60, 0x10, 8, 1),
+	PIN_FIELD16(109, 109, 0xd60, 0x10, 6, 1),
+	PIN_FIELD16(110, 110, 0xc60, 0x10, 14, 1),
 	/* MSDC0 */
 	PIN_FIELD16(111, 111, 0xd00, 0x10, 14, 1),
 	PIN_FIELD16(112, 112, 0xd00, 0x10, 10, 1),
@@ -368,20 +382,6 @@ static const struct mtk_pin_field_calc mt7623_pin_r0_range[] = {
 	PIN_FIELD16(119, 119, 0xcf0, 0x10, 10, 1),
 	PIN_FIELD16(120, 120, 0xcf0, 0x10, 6, 1),
 	PIN_FIELD16(121, 121, 0xcf0, 0x10, 2, 1),
-	/* MSDC1 */
-	PIN_FIELD16(105, 105, 0xd40, 0x10, 10, 1),
-	PIN_FIELD16(106, 106, 0xd30, 0x10, 10, 1),
-	PIN_FIELD16(107, 107, 0xd60, 0x10, 2, 1),
-	PIN_FIELD16(108, 108, 0xd60, 0x10, 8, 1),
-	PIN_FIELD16(109, 109, 0xd60, 0x10, 6, 1),
-	PIN_FIELD16(110, 110, 0xc60, 0x10, 14, 1),
-	/* MSDC2 */
-	PIN_FIELD16(85, 85, 0xda0, 0x10, 10, 1),
-	PIN_FIELD16(86, 86, 0xd90, 0x10, 10, 1),
-	PIN_FIELD16(87, 87, 0xdc0, 0x10, 2, 1),
-	PIN_FIELD16(88, 88, 0xdc0, 0x10, 8, 1),
-	PIN_FIELD16(89, 89, 0xdc0, 0x10, 6, 1),
-	PIN_FIELD16(90, 90, 0xdc0, 0x10, 14, 1),
 	/* MSDC0E */
 	PIN_FIELD16(249, 249, 0x140, 0x10, 2, 1),
 	PIN_FIELD16(250, 250, 0x130, 0x10, 14, 1),

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261218-mt7623-sort-pull-tables-e52ad1d0c809

Best regards,
--  
Minase Ray <nemu1.2500.o.o@gmail.com>



