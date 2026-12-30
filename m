Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 344F7606A31F
	for <linux-mediatek@archiver.kernel.org>; Wed, 30 Dec 2026 16:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n/bIQnE0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kvjJCqe4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=dKqoIVsaoCPylR8bFK0qr0BIcCVFt5d94CkuCeakn2w=; b=n/bIQnE0/5C/9E4XZRSpls+nub
	5v1ABkbx8Xei+kv7wFhRPgOYhvSYp50mT8vLtFyGsdCawTV0A91sLliItxyZTENhHE7xYJILgS3Ff
	CPeJi1UBQ9y8KuENRT+jn5uBeF6Eqwrmbbdaz8XO53i2pQnK4NQq6xWvJ5/q8ceSitUyZypBjOFOW
	xBPmUwbNaScpV0zJ6qx5IQlsJ7ef5lXYYjVUKxYCK7nAbpqvghiXnK5ihCUqTYtQDCCmaqS0NuVlR
	4JzDmzEYK9RfmtOSVJSkpm015hUCWCyllT8S/R9L6fJJnnArmooVxv8iUTHl8Q3k0MpNr/PNnCQkT
	VQ7SWc/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiwPv-000000062OU-3tlG;
	Wed, 30 Dec 2026 16:20:47 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiwPu-000000062OM-1cIR
	for linux-mediatek@lists.infradead.org;
	Wed, 30 Dec 2026 16:20:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DB21844581;
	Wed, 30 Dec 2026 16:20:45 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798647645;
	b=bRV2fJ34guJ61XF/tykHmC9YQ2NgmUiZU2jvYBftLUT7Ur0BwXSdANrKP1RcjpghoqD5
	 mqUkrjjFz7wjJkjzE/obQm4y1IWxu+movEmDfDdfgpEz9dyYOxJweMcjUfQ4hPAykeqf4
	 Y8CvfGyzs53shg5XeVgmRJxfpydj+IiXEmRDkTxS/cIpgsUE8IpFBeR6FToQUzx7EhpEM
	 AgGWX/wCisxaPM4oTm9HNOFV5RMavah/VA6wTSG0/J71SMiFrJDXuljki4BPVfOp5o6r/
	 xXTx9Mr+KD2oXzo+Qwh2Lfq7xvTVk2WS+T3B7JQMcOZ3IFPGgnAor+wxnLFJQViiV1g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798647645;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dKqoIVsaoCPylR8bFK0qr0BIcCVFt5d94CkuCeakn2w=;
	b=C+ax0rUrZiDE9q+2fFoiwYqGFwEI/rMRgYC+yoYMNRGYH/xKxXx5DUVhvq0i7EK9lBdj
	 LmE0k/eeYq0SNI3p8aLxyMqZ6D+EA1IzooWubweTvOK0/NOCSgv+Z7DXDRqT/k+tt+LEU
	 gaHNuR2EwrtHiaFjWBig95Xi+U2zE3KwfzAvRy9oCflYHrJ863HuON4OjjPQ6zxGdyeGH
	 Zsd86oMvC2HZ1NfP1BAcLMQ93v6aMu3o1DrfRPwfYrcxEjQG3fkkBzk+DootiFJKtOZKQ
	 SYgTXvuqnpmpOA3xdSRkjBkpx1xifBJIXN26fyVXMh84mQhfCcFO4oD9m5KdeiV2XIg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 406191F000DB;
	Wed, 30 Dec 2026 16:20:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798647645;
	bh=dKqoIVsaoCPylR8bFK0qr0BIcCVFt5d94CkuCeakn2w=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=kvjJCqe42jlPldD20MvGT/+PXmsUb3pivpDN+AdodRC3dGq/1JtRkF1CpCVDCOzG6
	 1WqVQI3ULhKRx6fwfqC+yRLyQ+7MZfNiILBSFu905YKDlzQTU2rHCwO9x09BM/8zKX
	 SzL8XVmiqlgJ9fqbWDN6/djnDq2XxihTB+oxJGEpTqOvwPAG/LeDS/P5gLE2VqpC4F
	 hPIzS8E9eQidJhnDnSC+SG7MlNXiehccTYwCzhcgy+1xhzmlJKUbopKYvArR/exZc9
	 9sg3Gebm0fv0U7CQAgs8Na2rYNyeOeqxeiefNLkcfpLcgZKqmbNFA1tn22ZL5w9V1O
	 xtBd8wqAbx86A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C921158BC4;
	Wed, 30 Dec 2026 16:20:44 +0000 (UTC)
From: Christoph Krapp via B4 Relay <devnull+achterin.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 17:20:43 +0100
Subject: [PATCH mt76] wifi: mt76: mt7915: keep the throttle state when a
 band starts
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-mt7915-throttle-v1-1-a82a202520f6@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMyw6CMBBFf4XM2kY6BAR/xbjoY7Q1WsxMNSaEf
 6fF5Tk59y4gxJEEzs0CTN8ocU4F9KEBF0y6k4q+MGCLg8auVa98mnSvcuA55ycpg76bxlGj1wb
 K6s10i7/98QIlHuD6t/KxD3K5ntXOGiFl2SQXqkrWH/d6XTcg4P0YlAAAAA==
X-Change-ID: 20261230-mt7915-throttle-a2d398812d1a
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, linux-wireless@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, Christoph Krapp <achterin@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798647644; l=2703;
 i=achterin@gmail.com; s=20261228; h=from:subject:message-id;
 bh=KrnrrOPAr/XCxq6tfzVHB/yQDTf6A7Pi0Q1KZtZ14P4=;
 b=g2yZKeOl+lRkr9NQ1OPA0+1V6QZbp4bUD3wgsetQEx0OsZo5VxrwaQFJRmDjvY7GYghszW9e0
 UeLyWb/HjGyBoMqk2UUFLgI6HM5V7wVRYS5avFeabFnxmPluukD2/pP
X-Developer-Key: i=achterin@gmail.com; a=ed25519;
 pk=9L4CrZCPWHcNu/C6ylT1u733Wn02NIbhnh/RsIJjeW4=
X-Endpoint-Received: by B4 Relay for achterin@gmail.com/20261228 with
 auth_id=2023
X-Original-From: Christoph Krapp <achterin@gmail.com>
Content-Transfer-Encoding: 8bit
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: achterin@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christoph Krapp <achterin@gmail.com>

mt7915_run() always sets the throttling duty cycle to its maximum, but
cdev_state still holds the state set through the cooling device. After a
band was stopped and started again, or after a full chip reset, the
cooling device reports a state that is no longer in effect. Writing the
same state again does not help, because
mt7915_thermal_set_cur_throttle_state() returns early if the state did
not change.

A state set while the band is stopped gets lost in the same way.

Use cdev_state to set the duty cycle when a band starts.

Fixes: 7d12b38ab6f6 ("wifi: mt76: mt7915: call mt7915_mcu_set_thermal_throttling() only after init_work")
Signed-off-by: Christoph Krapp <achterin@gmail.com>
---
I used an LLM (Claude) to find the bug, write the fix and run the test
below on my router. I reviewed the patch and the results.

This is the same bug as in mt7996:
https://patch.msgid.link/20261229-mt7996-throttle-v1-1-10d2310fc2fc@gmail.com

Tested on a D-Link DIR-X1550 A1 (MT7621, MT7915DAN), using the mt76
driver from this tree (238127baf887) on OpenWrt's 6.18 kernel and
mac80211, with small changes to make it build there. For the test, I also
lowered the minimum for temp1_crit and temp1_max to 20 °C so that
throttling starts right away, and logged the thermal events.

Duty cycle reported by the firmware when throttling starts, with the
cooling device at state 60. State 60 in effect gives 20 %, state 0 gives
50 %. The values were the same on 2.4 GHz and 5 GHz:

                                   without the fix    with the fix
  both bands stopped and started   50 %               20 %
  state set while they are stopped 50 %               20 %
  full chip reset                  50 %               20 %

The driver with the fix also contained the patch "wifi: mt76: mt7915: keep
the bitrate mask over a full chip reset", which I am sending separately.
---
 drivers/net/wireless/mediatek/mt76/mt7915/main.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/main.c b/drivers/net/wireless/mediatek/mt76/mt7915/main.c
index 4bb3e86c85c7..81a821fb679c 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/main.c
@@ -58,7 +58,8 @@ int mt7915_run(struct ieee80211_hw *hw)
 	}
 
 	ret = mt7915_mcu_set_thermal_throttling(phy,
-						MT7915_THERMAL_THROTTLE_MAX);
+						MT7915_THERMAL_THROTTLE_MAX -
+						phy->cdev_state);
 
 	if (ret)
 		goto out;

---
base-commit: 238127baf88779c7d6c4656baca0882affd8276d
change-id: 20261230-mt7915-throttle-a2d398812d1a

Best regards,
--  
Christoph Krapp <achterin@gmail.com>



