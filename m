Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C2DB606A335
	for <linux-mediatek@archiver.kernel.org>; Sat, 12 Dec 2026 04:55:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T/WeW98l;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=idlaRgD3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=aPF2c+Ts3n/HLwnhTmxO08ASP7EVxuei0t1bfApOaGc=; b=T/WeW98lPZi9Dvqu/5qngXmRfS
	EL4hPPEyJ9YoaLujoSLQeC0QNwdQcSTsD0BOdjuAehN0u/nrPaT0cGDT7BDiM4P3TtyJCibGs/rtK
	QOXiG8TfdeT3Z4T8RGpDGlVdvRchSKnFhh6WG0ejNlRaRLD8Mw1yQ51UaK5m6PEhwsfI+BBANnBoy
	9/kTnDnXrbePpA7e6OdPixFZJv08Kw7OcocABNXfuPvMhP4J6jXQTU5HnFSXmL61BhsRXC68Uvo3T
	oz+SGFjwjvnnnxLOqTL0GEIkXBveiUZLwaX/NfTKF/oZQgNwYcrNlVLMMILOyFWxRJAbm0oYBFwJI
	sm4fSGOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcF92-00000002VUR-3907;
	Sat, 12 Dec 2026 04:55:40 +0000
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcF8z-00000002VSH-0unK
	for linux-mediatek@lists.infradead.org;
	Sat, 12 Dec 2026 04:55:38 +0000
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f0634667aaso7515985ad.0
        for <linux-mediatek@lists.infradead.org>; Fri, 11 Dec 2026 20:55:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051336; x=1797656136; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aPF2c+Ts3n/HLwnhTmxO08ASP7EVxuei0t1bfApOaGc=;
        b=idlaRgD34dR7cYPeof0X01PiW71kyENW6kOMwPLwqVRI0oSmLPkk8s/6YUVywt67rL
         l3ZEa6YBD3C6sO69Dm+Ry3W7YIoCa1q0wYTU9aqYj7JvdTmaLDqRgNOeLKuKlakPQsm3
         HRfclJB7plnu8BPD6mkNqxakkU2JrBWTa4zRgXuc0jeQ3yBmZRFIZ0MvwvVn8ySsai1G
         w6leruOAiKhTOJYFEaGR3i3o0xTUoY8NQ576X1w6c/wj83A3tmXPpmDNLbua/YCRDCm6
         Dc2YK9Rb06hDYVcADEVErCXqRBUIh94G7ndM1efEdROxUCWokzP/NlBdWnKcr3qz4z6N
         EtoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051336; x=1797656136;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aPF2c+Ts3n/HLwnhTmxO08ASP7EVxuei0t1bfApOaGc=;
        b=LG+e7f5pbkv1GUfS/2fYUvN3de/4/Nd7DdTWnkCG1RQFHUxA/F2UQuSoQSJMVlodVd
         KQmvz6cgsQp8dcHNaQxPVhP54d1hx1w6vBqucHE72Fyl63DMrU+XOHAueeN6UUk4gHqS
         Qb9LA1XYHYYTz4etoa2C1FkIOGXFMSHfQFxFvRekmXZ4E/rv4QK8EY1AVtwCVtN2zmPh
         koAs2I0Bf1w/bX+VhQ9Q5aqxx8m24aktgdJ4OlGrTemsWxvfYbGDGJFccCgr3vlAF6E4
         HaVgUnYgW24fkfJwGgPUcPmVJPj7cWehAOO8+IFewpleafTpfJFF+a4HBTshoUy/jB2+
         /LjQ==
X-Forwarded-Encrypted: i=1; AL+hErF864HuAA0ol1lcWzxZhKtMcI2uer5JmliyuvvjgCUtXwSdCBy4HC4TrpqEMhr5CNlAXakR4cJy6eKvPaz12w==@lists.infradead.org
X-Gm-Message-State: AB4q+uFqsbGxzEHfCA/6EXKMj396Mz0XVL4K2PlrcPXq/fbY+k+U9WiB
	rLx0LcsK1T0axw8YEYjst6BJ3VafpCZ4wY1/TPxvk0Szpg16PpxCQZYb
X-Gm-Gg: AZFdTZd4XzouW+nOIRjFsP2ctuZ6HMo3nJqnDwTPseAJ7Ai/25Ct6Flx/KdHF4pGqrl
	9zaUsJz49PcJugX7TR+wSZgyg1RwyWyVWELw5zqxHDd6ro534WflljMrsi8cZJynhVrTpjub+Qi
	bHmHeUfEX0eD0jYIqCiUzXQqUrotugYvQfAWaybff2iXc+0pHMIH/yWgxNlNUzACwph6vZhvhCw
	et3KNScIJpAnN/dbQKkzamEU+ZMkOea9Gs/c6bzEcaxs/wLuvMhOCmEGAMPB/sPVKXQnXsWE9uL
	S7owSH3T4L2SMKmdbp3a1L5wiDYJlzCBRMRALR8dD0vLhBIfrOlzKxuwJgRmReuMX7q0ojb1/PF
	ExaMV6OpLyOWgunSsFWyeSSOy2qf0HRHnFDhEZ8ytwF7Zlh+9XDKr8AWg46mDMaSkmfrt/THXqY
	RXUH2xEv18ig93weskBN/DjmXmy6B2YgrSXBYuO4uRp75Xw/Yq2ujXe2I8i4bTpm3ueDFW3YDBQ
	3moPrIJSSc6yo+0Zzx7cvFKGJ+9XWdKOzmPMoxkjNRDSaVWAPAq59IORY0Ic0DkN8pcqcKIC/qK
	Xh4JsVYMxs15SnF4YQ3xYupkjkDqfnBsgk8MS467iPOCqmuXhhIcz12YR3t6s1ybMRzYeX/qgIn
	ybGort+janIpNSiPgo+bmbnp45S0A7/oSf239Ok9KbE/XlF+JI90SEOqU2LY5w583VuKOXgrTNb
	3PbeRMfmyFK/ulf+8EfASNBOofmuqz0idVhTb5NXXbbPA8DIJEgB1tWSk0mKE=
X-Received: by 2002:a17:903:4b28:b0:2e9:199c:f800 with SMTP id d9443c01a7336-2f49a932963mr8727845ad.37.1797051335662;
        Fri, 11 Dec 2026 20:55:35 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm31399105ad.49.2026.12.11.20.55.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:55:35 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-fixes v3 00/10] wifi: mt76: mt76x02 fixes
Date: Fri, 11 Dec 2026 20:55:17 -0800
Message-ID: <20261212045527.1437149-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_205537_366871_8CA2D6DF 
X-CRM114-Status: GOOD (  19.50  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes for mt76x02 (mostly the MT7612U), plus two for the mt76 core,
for mt76-fixes. They are independent of each other. The series is based
on mt76-fixes: patch 4 and the A-MSDU fix already in mt76-fixes touch
the same part of mt76x2/usb.c.

1-3:  bad-FCS frames no longer go through the station's block ack
      reordering or update station state, and TKIP MIC failures are
      reported, with a station's stale hardware group keys cleared so
      that they can't cause false MIC failures.
4:    reset an MT76x2U/MT76x0U whose control requests time out, instead
      of hanging the wiphy.
5-7:  off-channel scans no longer stall TX for seconds: skipped txqs
      stay scheduled, mac_stop no longer waits on TX pages, and the
      calibration work leaves the scan channel alone.
8:    a failed resume no longer leaves freed USB queues behind (oops).
9:    the MT7632U ROM patch semaphore is released on every exit, so warm
      reboots no longer break the probe.
10:   the first frame encrypted in hardware with a new key no longer
      carries CCMP PN 0, which receivers drop as a replay.

Each patch says how it was tested. 4 was tested with an injected
timeout and 8 with an injected init failure and an injected timeout,
9 is build-tested only, and the mt76x0u and PCIe parts are untested.

An AI coding assistant (Claude Code) helped analyze the problems and
draft the code and commit messages. I reviewed and tested every patch
as described in it.

v2: https://lore.kernel.org/linux-wireless/20261211010505.625785-1-rosenp@gmail.com/
v1: https://lore.kernel.org/linux-wireless/20261210001619.110708-1-rosenp@gmail.com/

Changes in v3:
- New 2/10: mt76_check_sta() returns early for frames with a bad FCS,
  which could otherwise update a station's RSSI and inactivity, count as
  BSS airtime and, as a corrupted PS-Poll, release a buffered frame.
- 3/10: keep a station's WEP group keys in the hardware, as a station
  transmits with them; clear an interface's shared key slots when it is
  removed; don't report MIC failures for unicast frames with a group key
  index, which any station knowing the group key could otherwise send to
  start TKIP countermeasures on the AP.
- 5/10: keep the skipped txqs in an array on the stack instead of on a
  list through the txq: the reset paths of mt7615, mt7915 and mt7996 can
  run a scheduling round alongside the tx worker's.
- 7/10: also cancel the calibration work when a scan starts, waiting for
  a run already in progress, so that a run pending from before the scan
  can't delay the calibration of the operating channel.
- 8/10: the control request timeout handler no longer queues a USB reset
  during resume, which could race with the wiphy resume or reset the
  newly probed instance.
- New 10/10: don't send CCMP PN 0.

Changes in v2, mostly from the review of v1:
- Dropped "wifi: mt76: mt76x02: don't send rate probes ahead of the
  queued frames". Air captures showed that on the EDCA queue, most rate
  probes still go out inside the A-MPDU before them, at its rate, even
  with a block ack window of 0, and clearing their A-MPDU flag instead
  breaks up aggregation. It needs a different approach and will be
  sent separately.
- 1/8: also clear status->wcid for bad-FCS frames: on PCIe, skb->cb
  still holds the DMA descriptor info there. Fixes: tag corrected.
- 2/8: no longer clear hardware keys when a key falls back to software
  crypto, which could send queued frames unencrypted and could clear
  the group key of an AP interface sharing the WCID. Instead, clear a
  station interface's shared key slot when its group key is removed:
  a station never transmits with it. Fixes: tag corrected.
- 3/8: also switch the register accesses to ones that read 0 and write
  nothing once the bus is hung, like mt792x, so the tx status worker
  can't spin on a FIFO that reads as ~0; set the timeout handler under
  usb_ctrl_mtx.
- 4/8: return the skipped txqs once the scheduling round is over, so
  that one put back at the head of the airtime schedule can't end the
  round before the txqs of other radios.
- 6/8: don't queue the calibration work again while scanning, so the
  run queued at scan completion isn't delayed. Fixes: tag corrected.
- 7/8: set needs_binding instead of queuing a USB reset from the
  resume callback, which could deadlock against the resume of the
  wiphy device. Fixes: tags corrected; subject changed from "reset the
  device when resume fails".

Rosen Penev (10):
  wifi: mt76: mt76x02: keep frames with a bad FCS away from the station
  wifi: mt76: don't let frames with a bad FCS update station state
  wifi: mt76: mt76x02: report TKIP MIC failures
  wifi: mt76: mt76x02u: stop USB register access after bus hang
  wifi: mt76: keep skipped txqs scheduled while off-channel
  wifi: mt76: mt76x2u: don't wait for TX pages when draining RX in
    mac_stop
  wifi: mt76: mt76x2u: don't calibrate the channel being scanned
  wifi: mt76: mt76x2u, mt76x0u: rebind the driver when resume fails
  wifi: mt76: mt76x2u: release the ROM patch semaphore on every exit
  wifi: mt76: mt76x02: do not send a CCMP PN of 0

 drivers/net/wireless/mediatek/mt76/mac80211.c |  8 ++
 .../net/wireless/mediatek/mt76/mt76x0/usb.c   | 20 +++-
 .../net/wireless/mediatek/mt76/mt76x02_mac.c  | 38 +++++++-
 .../net/wireless/mediatek/mt76/mt76x02_usb.h  |  1 +
 .../wireless/mediatek/mt76/mt76x02_usb_core.c | 92 +++++++++++++++++++
 .../wireless/mediatek/mt76/mt76x02_usb_mcu.c  |  5 +
 .../net/wireless/mediatek/mt76/mt76x02_util.c | 24 +++++
 .../net/wireless/mediatek/mt76/mt76x2/usb.c   | 20 +++-
 .../wireless/mediatek/mt76/mt76x2/usb_mac.c   | 10 +-
 .../wireless/mediatek/mt76/mt76x2/usb_main.c  | 18 +++-
 .../wireless/mediatek/mt76/mt76x2/usb_mcu.c   |  8 +-
 .../wireless/mediatek/mt76/mt76x2/usb_phy.c   | 10 ++
 drivers/net/wireless/mediatek/mt76/tx.c       | 37 ++++++--
 13 files changed, 269 insertions(+), 22 deletions(-)


base-commit: 7ec7ce74c41551aa39e0c1d6a69c4a2c66377c32
-- 
2.56.1


