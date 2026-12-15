Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB92E606A31D
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 05:10:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MoypdbAt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JLW5iwzh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FR2RiKPHZoXoCCHculMNBmg/7tzSFagCujMfkapExEE=; b=MoypdbAtEowOtr7RTN+5siqqiG
	g+4OpzHqjaOTMH1wrq8Zljo24DL1KLIsIX96OQevq8k32vUdaztqcbC49jRte2UCBz5ENw7YR7lYj
	i3tF8TTjWpni8I5fmtfN7l4vZIjgWhv7XdL+Q7kVBCmfFdyJ1fn7whigkL2w6PQ7Hc+fw7cCc3x8P
	C0bRz6G5HtCtjoDGEjyvlU9pyh47CvXOHkqwI3GO4fSIwYW3TBJOdGecEODI6n35VM9ty1UcG7/SP
	M1/I+29T/gtaTVMrQjX4mrhjNHUpNfFzsuqCpKKIXnDJd8w9nwx2xyQJyvtzOvmTgSDOjUMYuBBNx
	sewSHmPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKo5-00000009dPi-2Hcg;
	Tue, 15 Dec 2026 05:10:33 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKnt-00000009dIo-3ZL3;
	Tue, 15 Dec 2026 05:10:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D24F561916;
	Tue, 15 Dec 2026 05:10:20 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797311420;
	b=OFYREqxuetsvGJJrECln3tOJLtS1InJZkLWUAbajDr5LeYm+gZAkzEVoub4MtYoij/ue
	 u2GP0JhQ6vt0k/nl0GBgh0WzjmD/u9DZ2utbrI11w/9FJqS5joDD1tUQIcCnfZXJTY9L+
	 G14Ln5857pHNCuN8pD5ASiNUhG3milWSqJfX98pYkldqhd8Zl7TeZ8n/OPo6rjv6a+hCv
	 QRMJcR3jTgwWjokM+lxRtR+U/x3184zhYI1KP+eE5TCaOfonDJZXS0gXWRpPbx1u+BpP/
	 J8UXlr+iBh0A7hZaQGfX8EzDc1ndpBF5rU0PaPYSLcC1ZPrwyybPe+I0qlaLtZ46OUw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797311420;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FR2RiKPHZoXoCCHculMNBmg/7tzSFagCujMfkapExEE=;
	b=AR0o6qXCOUjyjrtvOE5f3SGB9Geb1WIyvSNR4RZWY49TbMDd77sE359fBvdgljylCy4k
	 d5gbxuLEvZzIpUDWXxaexfLUK0DbC/yDES5WF7x5jvI80NVhUuc7CeDAScNmrRS8X0nUx
	 MYcA+ighrAMq3JD1xHrjKCIbcDhScWqR4xJAUeSqu9EMDljtmA/g50N3rPuwn0/FFQHY5
	 NDLYAO1IAD2dxYjm1A1lp4Rhj6dLmsABGCgZ3JrfOhY25w8uPQMpvkXxh0B/ZwyEM5TNB
	 Nz7IwcOFzVFqHZl+5C8I9bnNmmO3yOuLPqExAtXhnup6bxY9u6W4EFHg1WW5s48vjZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0CC0B1F01565;
	Tue, 15 Dec 2026 05:10:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797311420;
	bh=FR2RiKPHZoXoCCHculMNBmg/7tzSFagCujMfkapExEE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JLW5iwzh91w17d2CPYQlrKlcyIcOlf/Aflrr9YyxDgZDtb6P+HyoQcxLt1UhPJVbv
	 DLFYdZymeH0Ap6CQtz4TF60sz7cGpchtqD2xU0p5JeFwlQEKTxlDUPbV0l735TdycP
	 eFY1DIJl6gy10pPQhBH4x7kZKlK8Z9/XxTB1kqa/HSVdlykVnvHZNI1cC2WZZG3TCG
	 z4RkOmerqESnlsr2jjvrq5PmtKBQcf0dZ0HsfLiMUt6JwR0FAHSVtIl5jOWXupRduU
	 lIWzybpAjfWSJJ7hxKbU0n8p9asZLoyMbE8seudoKwr6Zab9oNMI77UoSN9h8BK2cP
	 aYTOlK6stTg6A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9609553F8E;
	Tue, 15 Dec 2026 05:10:19 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 13:10:17 +0800
Subject: [PATCH mt76 1/2] wifi: mt76: mt7921: check each TX free entry
 against the event length
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-mt7921-event-len-v1-1-6e0a5dcb5277@gmail.com>
References: <20261215-mt7921-event-len-v1-0-6e0a5dcb5277@gmail.com>
In-Reply-To: <20261215-mt7921-event-len-v1-0-6e0a5dcb5277@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Ryder Lee <ryder.lee@mediatek.com>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: Sean Wang <sean.wang@mediatek.com>, 
 Shayne Chen <shayne.chen@mediatek.com>, linux-wireless@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Maoyi Xie <maoyixie.tju@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797311417; l=1624;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=+LHHaIfAQGzkdmHzaDX6TkVOb3LfzVmNP8z9K1MXOa4=;
 b=wMY/p7y0B92mQyXQbc6xJZN0uKIHpB99aISTqLVy+lXM9mBFfaKavSoxSMAT9qaFKaJuSlQOd
 mGF7AkPStRsDU0GLZAK7CovWf/7Ehw0GADFnBy+OgifYHxEPcwOQgdM
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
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
Reply-To: maoyixie.tju@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Maoyi Xie <maoyixie.tju@gmail.com>

mt7921_mac_tx_free() checks that the MSDU count of a TX free event fits
in the event. Each wcid pair entry then raises the count, so the loop
reads past the end of an event too short for its pair entries. It can
then release TX tokens that the stale words there name.

Check each entry against the end of the event, as commit 2b685ba7d424
("wifi: mt76: mt7915: fix bounds checking for tx-free-done command") did
for mt7915. Use break so that the frames already released are still
freed.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 163f4d22c118 ("mt76: mt7921: add MAC support")
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/net/wireless/mediatek/mt76/mt7921/mac.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/mac.c b/drivers/net/wireless/mediatek/mt76/mt7921/mac.c
index 1eb33d75c35d..003fc5d7bf97 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/mac.c
@@ -504,9 +504,14 @@ static void mt7921_mac_tx_free(struct mt792x_dev *dev, void *data, int len)
 		return;
 
 	for (i = 0; i < count; i++) {
-		u32 msdu, info = le32_to_cpu(tx_info[i]);
+		u32 msdu, info;
 		u8 stat;
 
+		if (WARN_ON_ONCE((void *)&tx_info[i + 1] > end))
+			break;
+
+		info = le32_to_cpu(tx_info[i]);
+
 		/* 1'b1: new wcid pair.
 		 * 1'b0: msdu_id with the same 'wcid pair' as above.
 		 */

-- 
2.34.1



