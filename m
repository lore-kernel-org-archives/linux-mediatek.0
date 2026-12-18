Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A70606A32E
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 07:35:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1wT/TQ/S;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KXoPuSfN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wAO7pfuqaF3eBmSeSXJMW/LgbKT9A5t0kr13DFXyO+s=; b=1wT/TQ/SZxYRU9u4PFIvjr7vYC
	9a2ykpLc8F+FZoTpDHChIMpk5JWicJTFCAEAYusZ0KZYau0g4o1bnEmtPv0rdoX/7r+HtiFv88GqU
	ttopY56I30uF8/BPGO/fcDPr6eSY6/HfCzggLSyxY8U0dilUxzA2zWP/xN0II1EVtbsU9NjXeriJX
	fRxgYjLaU9hQNsff8SSMdEyoGB5P/sFbKPjzkkUhS4j9nxVi4jnDz6m9wcFs6W+YtoIHPccIb6nKn
	+VSwKAWs4gGPtK7IK0GoPiObLlkhMhXQqhk4DAnP5jPo+pipCmn5LbuBhXDxy79xRC0d635d+8LW3
	enYBD9sg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSUo-00000001Tw4-3dNK;
	Fri, 18 Dec 2026 07:35:19 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSUS-00000001TtS-3GZY;
	Fri, 18 Dec 2026 07:35:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 506E240889;
	Fri, 18 Dec 2026 07:34:56 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797579296;
	b=j3G/U8A1bnu9WfSVwFp+mowqq//NZP4Wx+mpnSqJKoOcKssqjWRGZ31hxG8kvR/zi/Dg
	 ND0cReeeIblvKe+RpTzdT3HuC9jRX9Ur0CV6itzj4KwhesVJXZ34caRsiHr8RofRvJUJu
	 OzvkiR8ygAMFKeWORG1Q56/aqP30PyDbl0PPSKxIiDPwbLWRJ6vpf/jGpn0ncGK51xfla
	 BmNtDlccI8SvJxY7G1PnQBWNNSrCj+wgEMD2SfGpreKorH1ti69f1TbzIeGCczniIShod
	 vxlvalAC7OUxPgYajDkKgv5EKXJhUyJWruJdqOGlHKPVRtz+RvscQjCTKsgFyHNce7Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797579296;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=wAO7pfuqaF3eBmSeSXJMW/LgbKT9A5t0kr13DFXyO+s=;
	b=VGNZuDudbEBthyOyJWA/cIT6jKpZluW5Q1vt779W5YGceBcWVtSwlC2SAtE2NYrpH+iu
	 hgBLmjB1z+AK+4100ZYS8nQKz/KaZPmC+Ts/WLNxYl+bj1X8SYMR3zm1/3RaLLYevw2v2
	 dq2W1VzgfoVtUJAHKesyFDe5bvBCjmaXLa6OS2Xx3ojjz69S1mCRzmuWVJuB6xjw+y5aN
	 /S3JZD1m0SeiLeMPqkq940dCzPj+fzQRdkmmn1EHGpAmcC9k7pPWKdeZbwUMmn9doUQMs
	 ZDjl+HitzWaYWsCF1v86yF2PY8ioliji2IHS6BaPar5OI4RQ6yiXNneM5i+Q5GCwYAg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 96DE01F000D9;
	Fri, 18 Dec 2026 07:34:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797579296;
	bh=wAO7pfuqaF3eBmSeSXJMW/LgbKT9A5t0kr13DFXyO+s=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=KXoPuSfNRyuwwzib7YUvVbHnTzV0UOlmNiPGSP2iGCl/8RwYCi98YLAJ5RaooEHlv
	 yyCmZgJYzlL52zvy90esiXRwwaasw7vfY5y3V8aGb45J8IgILwoBI44DbaCfU90ZhI
	 dfnISf4NmqDY80VQ7nJ7UxJ50x/xLN8e8PKESDeVFgntdDqfYSKOyKyKZD2/BEMg/z
	 OckY/iv9woTA5oJwOmzd3GQBrK/ExdLMoQWXWtGhy6pLqKAC6MEZct323FlMX2UxE1
	 y3G8xFp3hZuJ8Kgqh68D7ipiApuRLcutBjwE2igxjhkXdYVpBJrWzrHc+vxbWuBpr+
	 4kjWHii5XO69A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 28A854966E;
	Fri, 18 Dec 2026 07:34:55 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Subject: [PATCH mt76 0/2] wifi: mt76: do not fail a scheduled scan stop
Date: Fri, 18 Dec 2026 02:34:54 -0500
Message-Id: <20261218-b4-disp-4fdc6d7c-v1-0-1cd87a461e15@proton.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QqDMAwAf0XyvMDaSaP+ytiDNqnLYCqNGwPx3
 9fNxzu428Akqxh01QZZ3mo6TwXcqYJ476dRULkw+LMPzrsGhxpZbcE6cQxMEYmS40tLvml7KNm
 SJennv7zCc6UAt8Paa3hIXH832PcvKXCZzHoAAAA=
X-Change-ID: 20261218-b4-disp-4fdc6d7c-77f1d397289a
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>
Cc: Leon Yen <leon.yen@mediatek.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-kernel@vger.kernel.org, Shayne Chen <shayne.chen@mediatek.com>, 
 Soul Huang <Soul.Huang@mediatek.com>, linux-mediatek@lists.infradead.org, 
 Nelson Yu <nelson.yu@mediatek.com>, 
 Johannes Berg <johannes@sipsolutions.net>, 
 Matthias Brugger <matthias.bgg@gmail.com>, Rong Yan <rong.yan@mediatek.com>, 
 linux-wireless@vger.kernel.org, Deren Wu <deren.wu@mediatek.com>, 
 linux-arm-kernel@lists.infradead.org, Hao Zhang <hao.zhang@mediatek.com>, 
 Mingyen Hsieh <mingyen.hsieh@mediatek.com>, 
 Quan Zhou <quan.zhou@mediatek.com>, Sean Wang <sean.wang@mediatek.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797579294; l=3702;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=ULbk1vyaPlt7lZeyX6zkLw6ExmjbNtyHGcGYcoTPDdk=;
 b=SohDlylhx5FxjoCknrTR0fDtBd03TlCOVMYQEgK0dSPxCkAcbBGEJRzHJdLQ+vj05pYKRorNH
 wNGpaQx5xpLCHeAQsySkTO2V3xC1kSITtvm3QO1wPd4E4WZ0+69SB3i
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: hexlabsecurity@proton.me
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The scheduled scan stop ops of mt7921, mt7925 and mt7615 return the
error from their MCU command. After an error, cfg80211 sends no stopped
event and keeps the scheduled scan request, and mac80211 keeps its
pointer to the interface. 37e3308cb2b6 let the op return an error "to
solve races with sched_scan_stop", so that cfg80211 does not send the
event. cfg80211 and mac80211 keep their state until the stop is
reported or a later stop works. mt76 never reports a stop.

On the mt76 tree at 5b05cc15b1f4, the runs in 1/2 show:

  - when the interface is closed, the WARN_ON at
    net/wireless/core.c:1905 (cfg80211_netdev_notifier_call). Seen
    with the device unplugged, with its bus hung, with -EPROTO on the
    command endpoint, and on mt7925u with a stop command that gets no
    answer
  - no new scheduled scan: the next sched_start fails with
    -EINPROGRESS
  - a read of freed memory. The interface is deleted while mac80211
    still points to it. A stop requested on another interface of the
    same wiphy then reads it:
    "BUG: KASAN: use-after-free in ieee80211_request_sched_scan_stop"

Setting up the read needs CAP_NET_ADMIN and a stop that fails while
the device stays bound. After an unplug or a USB reset the wiphy is
gone, and the read cannot follow. By inspection, not run: once the
request and the pointer are stale, other code reads through them too.
ieee80211_scan_rx() reads through the pointer for a received probe
response, and nl80211_prep_sched_scan_msg() reads through the request
for a results event.

  1/2  mt7921 and mt7925: send the stop command and return 0
       whatever it returns. Its notes have the before and after
       results
  2/2  the same change for mt7615, whose stop op runs only on the
       MT7663 with its offload firmware. By inspection: I have no
       software model of that device. Built, not run

Other drivers already do this. brcmfmac, wil6210, mwifiex, wlcore and
ath6kl never return an error from their stop command. iwlmvm returns 0
for a device that is off. That return came in with 90ea15c1148b, for
RFKILL; that commit's message describes a warning and the same refusal
of a new scan.

The kernel-doc of sched_scan_stop in include/net/cfg80211.h says that
the op "must stop the scheduled scan" before it returns. With the
series, the op also returns 0 when a device that still works did not
get the command. 1/2's notes say what happens then.

The series changes only mt76. cfg80211 and mac80211 still keep the
request and the pointer after any driver's stop op returns an error.

Tested with software models of the MT7921U and the MT7925U (raw_gadget
on dummy_hcd), under KASAN and lockdep. I built the mt76 directory of
the mt76 tree (github.com/nbd168/wireless, branch mt76) at
5b05cc15b1f4 as modules, with and without the patches, for a 7.4-rc5
kernel made from wireless-next at cf8d283d5db6. cfg80211 and mac80211
are from wireless-next. W=1 and sparse on the mt76 directory print no
warning with or without the patches.

Not tested: a real adapter, PCIe, SDIO, mt7615 and mt7663.

---
Bryam Vargas (2):
      wifi: mt76: mt7921, mt7925: do not fail a scheduled scan stop
      wifi: mt76: mt7615: do not fail a scheduled scan stop

 drivers/net/wireless/mediatek/mt76/mt7615/main.c | 8 +++++---
 drivers/net/wireless/mediatek/mt76/mt7921/main.c | 8 +++++---
 drivers/net/wireless/mediatek/mt76/mt7925/main.c | 8 +++++---
 3 files changed, 15 insertions(+), 9 deletions(-)
---
base-commit: 5b05cc15b1f4ca4dd7f0da47e94cc44f897455a5
change-id: 20261218-b4-disp-4fdc6d7c-77f1d397289a

Best regards,
--  
Bryam Vargas <hexlabsecurity@proton.me>



