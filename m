Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86B17606A31D
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 05:10:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vC4LDl42;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D51KDQIJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yiQ6tH/p+kt2tZY+4iJaJNyPtXyFDJJfLUbhALTPCv4=; b=vC4LDl42CPnNEZd7JbiidZE9hn
	Q20HT1MVuX4lPFXgLo97H8BlV0sEAOnrEB0fg12DuZ/47gPpXRkPfDGIga3jjwZXrMMvCY26G8IWQ
	IWT/Iv0Z7yOr4yQjQTngmdCDmBbcjTAl36aQSMdXwC0M0eQwVQiKGeRx6DyUVYXJJ82GL5naTbMve
	axx6fz4d9uP+CjoreABr2MScRJ7ZBOWdNyKfKw6ekB85r/t+5ZeNICoFKeJTEzxifROnZuk+JMT2v
	mw5ZhUjpNvFT39tpYVkckqzwwnj6SbAmeaG6iatZ1pR5tv+gk7OV9BlagC1bku9/ZScq2gsImywvR
	zJ40endQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKnz-00000009dMF-1B58;
	Tue, 15 Dec 2026 05:10:27 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKnt-00000009dIv-2aV8;
	Tue, 15 Dec 2026 05:10:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 02B8261E50;
	Tue, 15 Dec 2026 05:10:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797311420;
	b=3ZGNN/7GNTChDAZ51HlN46Kr9SyURnCPe7EgcTkolEMWQseVLbNWXqdMCahVWLNSAmsR
	 Zu5IVb8sZP3jqNSYW0n7T76VmmUBOCKEIz8PHHEev5DSDwCl/ga/jV870Ungnb5jDzZTN
	 uwp6azlZajM4FGPfuJ1bcFL8T65y1tE7vycXQbpeaTObkJ7ryMJ1kLjl/ppi0BRdAZHDz
	 URigt6G71zMrZiMU9urg/VW6dD14ysWZ1ZvLnE5EKe040YMPGY6zy2X8k4mWR8t6cX+JU
	 z8TQKyC0WdxQvsGqTCLWGbnFBaJ9Bnx2lAIRHWQzcL/yDk6ti8UdtgEpZ/WxVMmyYjw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797311420;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yiQ6tH/p+kt2tZY+4iJaJNyPtXyFDJJfLUbhALTPCv4=;
	b=BrAqUrSMrUKfglGTvlU+RjeXRb7itkI0RSwtNQE+1kz2WkZZKXqESbK7AnNQj9h41+3g
	 Ry8f+CEOQYqNPbUl8snFdAkBEtou13Mmu5lltkSIIdLPLgPDUl3raDnohB2faJVf107dd
	 B5rAFcnLDKPnPzh5ynC/XcgnLHRfEntlf0hLU9cSPmuLD6LPX2F3ayrSXEcqbdidiP9HP
	 MCN1BIv0gDbefwVqaibhc32Ebn1ZEAKxTAqeurGCBtud1YRzShCICe6yydnzH//i6CLl5
	 L9WaxyYmYFPXcwFLexjBPPrnUL+JAnNOlaxHIWpqefQVtZyi0JmvN9tGJdoQ/QUmWSg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 432811F01564;
	Tue, 15 Dec 2026 05:10:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797311420;
	bh=yiQ6tH/p+kt2tZY+4iJaJNyPtXyFDJJfLUbhALTPCv4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=D51KDQIJrefjnwA7eCvBS7v1GG+PLwt97NWvIOUASFcSGlpx28d166rUWMHpEpIGc
	 MeS1xIzpE/VFNZtsuGoZoMS3EclJb9romBbBVwLMV7+ekAop/ejzbM4jk4c3SXNc6P
	 Fdo4YZVPOqISeHBJ2r4noK6xyuG7KQi2aBxbziweQ6KMaS8VSmayZJ7IO6Rf28d5oh
	 yZrHzcQZ0Ws/I9VNhqU98T84ubLMczmcHp4wsGrqxzROacqeoy7JhNcu6jzmJvMcOC
	 bKoUfYoFl6EzeMVS8iQ0Hlx7qF/ZluyXOOg4Xs06DfQrKKnXvQM6Wy76sWrTgNgUop
	 xvdld18oF4hHw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C934E53F9C;
	Tue, 15 Dec 2026 05:10:19 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 13:10:18 +0800
Subject: [PATCH mt76 2/2] wifi: mt76: mt7921: validate scan done event
 length
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-mt7921-event-len-v1-2-6e0a5dcb5277@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797311417; l=1609;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=ENROcFFZthcqbFYfV2vXfdYG63SIky1l5ZOFjNTdTIk=;
 b=uajxkPdNPPKVE/bYHjCPRiHmzIu3loKbpXWvC4r+vZQOgt0whUf+8Wau9/OSoG2O0QKSAdWQO
 5gXIifSIrzXD7CNiEyDpOuPtuIiDyvN/jAIZYevUpZbH7EEHdan7Pi2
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

mt7921_scan_work() passes event->alpha2 of a scan done event to
mt7921_regd_change() without checking the event length. The driver then
reads the country code past the end of a truncated event. Two leftover
letters there can switch the regulatory domain.

Skip the country code of an event that is too short to hold it, as
mt7925_scan_work() does.

Noticed during an LLM-assisted review. Reproduced in a userspace
harness under AddressSanitizer. Not tested on hardware.

Fixes: ae05055d30f6 ("wifi: mt76: mt7921: add auto regdomain switch support")
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/net/wireless/mediatek/mt76/mt7921/main.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/main.c b/drivers/net/wireless/mediatek/mt76/mt7921/main.c
index 4fabbf89d084..87ec657f0916 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/main.c
@@ -1048,9 +1048,10 @@ void mt7921_scan_work(struct work_struct *work)
 		} else if (rxd->eid == MCU_EVENT_SCAN_DONE) {
 			struct mt76_connac_hw_scan_done *event = NULL;
 
-			skb_pull(skb, sizeof(*rxd));
-			event = (struct mt76_connac_hw_scan_done *)skb->data;
-			mt7921_regd_change(phy, event->alpha2);
+			event = skb_pull(skb, sizeof(*rxd));
+			if (event &&
+			    skb->len >= offsetofend(typeof(*event), alpha2))
+				mt7921_regd_change(phy, event->alpha2);
 		}
 
 		if (test_and_clear_bit(MT76_HW_SCANNING,

-- 
2.34.1



