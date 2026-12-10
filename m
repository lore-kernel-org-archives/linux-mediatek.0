Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 372B1606A32E
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 00:16:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y8Ebh8Xz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ylDdF2BD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LAqOx260FCesL2kJThNm6AMYXRJcT7LWBKdBQQ7YdCE=; b=y8Ebh8Xz55Fpx7inUQXatuN3YE
	3oJuMr2v5m9CnzcA2O30GbEYlppq3vVsBPmRG7UI6aL4WD/pV1laVyoAoBqlViM8VLiF3VJF6R5Bc
	jZ3ExQPfWsXCJKN7ZtTNXOZ5CZk1Pvk7mWip1NavHywWoeYbJ5dz3nQv3DqsP07l93pvSgeGbkQI6
	xWyLK36iy4pizaojZUDPnHKUYovU4Jl/cS0DVyVuaDQZFywchD5bRNnOZA5m3/zxIxCP6V1BPku8j
	+M9bR20xq8Jxj6cl7mjZyXMjCIe//TWFFEjZSySJs21oFnSNh1Q5elbFj8hrARdbzy4LNz+pyQS8g
	uHDNsLRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRpy-0000000DUax-3yOI;
	Thu, 10 Dec 2026 00:16:42 +0000
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRpw-0000000DUZZ-2hFU
	for linux-mediatek@lists.infradead.org;
	Thu, 10 Dec 2026 00:16:42 +0000
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-3866a784546so2239925eec.0
        for <linux-mediatek@lists.infradead.org>; Wed, 09 Dec 2026 16:16:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861800; x=1797466600; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LAqOx260FCesL2kJThNm6AMYXRJcT7LWBKdBQQ7YdCE=;
        b=ylDdF2BDWTFuNqM9tuzkcEDFpCJbduF+5kC+2dP+h7RotvJFjDfHLvh14QC5VkZYWv
         FTsicdnUBovtiqR15abA2EMsDeO3kNs+SozRJXgRyhHSHVLL98BTnHYqgBcpi7qxzGI3
         +3aDeTvXks0Ednbgi3MyBKqzW2CAw9Imycw9CHh95D4457x2A2UV6R9RSVS8enOLS7CL
         KEi+b6kf9J58G8lF9FXFzcGAnhxyHMcfH2LomWVtSRPum7W5pr5vlbiia+o8XycS8bpT
         U+V9ExKhyZslF8WmiQO8ItNGr4LdvUPHcFiUz2rK60nUyRYaMlTGA2tT+9n0Xh8AMRp0
         en9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861800; x=1797466600;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LAqOx260FCesL2kJThNm6AMYXRJcT7LWBKdBQQ7YdCE=;
        b=R1g/xRagWMF3WRoiPyvgEQQjzo/e/7VNXRiJz6Fs4RygsxUVTWvlNOAM33H3wjlThR
         hQ5cChMdXHveUnElPXQ+q457zqX/3iqKU3YT0he5xEKgDfu2Qrv1ZbLZTquOsudIxB+f
         UNRnx4GygOXtWI6GDeJycHZ3M+2m3JYL5yTPZgxNJILlzRHpZK1IiL8WGh0f7Y8mYFnP
         2jcaFA1ezGSPkoo5QatcoI9y4pXBefccR0gr0bREZklEsfOCbSsNQ+qoK2+DTw+tot87
         n4q57jIv7p4t9PXWdE7lMYnk2m1l+t6CkN4vXZXGmeR0WywGbrqCSRSHxm5vYjw4m5WK
         LiPQ==
X-Forwarded-Encrypted: i=1; AL+hErFOLe0RbKwO88eHYEAAO5aCSsbUoDClNnbkwDcLA6PydCoYd6E8o8LcpV1CJyJ/S7T+7LyzgKstb3GPcNDvpQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGeLjRppeW71NKZFAmlfd7wYWYR3FP/N2psiLfHHFLE6inu/ZGu
	+t6p9CEgULIEmS9iBaSQBvwKNBmdKBPtYHrLojqzhGf03LQdGapXbChI
X-Gm-Gg: AZFdTZe678MexgkkihLrrwnVOlcsy5Xr3oUXzfpr3094P6a0HX35wwumEzh6qCynZ4/
	yIzGJ1AEcmpQgqzZ1DBojnS/NcxdvRln5iAisT8GGD25rB3/9MQwLIsw1eF6xEE/WmXtsavI1E5
	+QHvZFtzAPZPDIk2Nmz9x157D0J6L4GdN/HR60neLBjyUeIP77A7UpttmUxp1ZsTXdi1GjQQQq3
	Mgafl439EhwA767oRsPy08ZVLO+PcRTMu4xzr+l7e5pSf5WDeRUK12P/X5JZ9nHvPPWoujXlWHB
	f6vdoMuZx2XdLzZWpVCiDlnx9k7B0m2Q1L+SGe4deNVFp8ULP2rDaw1KmWqw3glxzm0ktJa/FWP
	TrxYPZRKmWmmrwAtBa1KwmfHww9FR1PhuXp5fe9fRvoRKRbQqk6CmLkC+/XcDyvBmhp9vDGneiB
	Lzvkfj35Y2QK1VeRso2uWZvJrxnYAKsQwTKbbYAyAkq0EUJuzH+Ld824SAbphhjIsDWeV8ZIy59
	Rq5F3CyvpWEtReMtUiApqxNwmpUJRHT9nXxiouJ0wIG5dkmR+w6l3Khuwi5Xlr3qsE395aetDb9
	QukUm18BZSjXYA3Tn+fW4fVSeg/8yg6J+Bs4A2BRD/KHd1S/1FSR+k7iZhz/Am1roY2/DxcFwnn
	fHe+Qm/01wDbmHidsp/PtHp2b1ByM+fwhZ1O6j3QSnfdn94aTABkacE8O4XKJy3djaoaFyEor9H
	g3/Q==
X-Received: by 2002:a05:7300:8a9f:b0:386:548e:e533 with SMTP id 5a478bee46e88-389bc354d6fmr3489735eec.18.1796861799649;
        Wed, 09 Dec 2026 16:16:39 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:39 -0800 (PST)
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
Subject: [PATCH mt76-fixes v1 0/9] wifi: mt76: mt76x02 fixes
Date: Wed,  9 Dec 2026 16:16:10 -0800
Message-ID: <20261210001619.110708-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_161640_993137_E4B64DA2 
X-CRM114-Status: GOOD (  10.46  )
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

Fixes for mt76x02 (mostly the MT7612U), plus one for the mt76 core tx
scheduling, for mt76-fixes. They are independent of each other.

1-2: bad-FCS frames no longer go through the station's block ack
     reordering, and TKIP MIC failures are reported, with stale hardware
     keys cleared so that they can't cause false MIC failures.
3:   rate control probes stay on the EDCA queue, so they no longer jump
     past the receiver's block ack window (large TCP throughput and
     latency gains with an MT7612U AP).
4:   reset an MT76x2U/MT76x0U whose control requests time out, instead
     of hanging the wiphy.
5-7: off-channel scans no longer stall TX for seconds: skipped txqs
     stay scheduled, mac_stop no longer waits on TX pages, and the
     calibration work leaves the scan channel alone.
8:   a failed resume no longer leaves freed USB queues behind (oops).
9:   the MT7632U ROM patch semaphore is released on every exit, so warm
     reboots no longer break the probe.

Each patch says how it was tested. 4 was only tested with an injected
timeout, 9 is build-tested only, and the mt76x0u and PCIe parts are
untested.

An AI coding assistant (Claude Code) helped analyze the problems and
draft the code and commit messages. I reviewed and tested every patch
as described in it.

Rosen Penev (9):
  wifi: mt76: mt76x02: keep frames with a bad FCS away from the station
  wifi: mt76: mt76x02: report TKIP MIC failures
  wifi: mt76: mt76x02: don't send rate probes ahead of the queued frames
  wifi: mt76: mt76x02u: stop USB register access after bus hang
  wifi: mt76: keep skipped txqs scheduled while off-channel
  wifi: mt76: mt76x2u: don't wait for TX pages when draining RX in
    mac_stop
  wifi: mt76: mt76x2u: don't calibrate the channel being scanned
  wifi: mt76: mt76x2u, mt76x0u: reset the device when resume fails
  wifi: mt76: mt76x2u: release the ROM patch semaphore on every exit

 .../net/wireless/mediatek/mt76/mt76x0/usb.c   | 11 ++++-
 .../net/wireless/mediatek/mt76/mt76x02_mac.c  | 24 +++++++--
 .../net/wireless/mediatek/mt76/mt76x02_txrx.c |  4 --
 .../net/wireless/mediatek/mt76/mt76x02_usb.h  |  1 +
 .../wireless/mediatek/mt76/mt76x02_usb_core.c | 17 ++++++-
 .../wireless/mediatek/mt76/mt76x02_usb_mcu.c  |  5 ++
 .../net/wireless/mediatek/mt76/mt76x02_util.c | 49 +++++++++++++++++--
 .../net/wireless/mediatek/mt76/mt76x2/usb.c   | 11 ++++-
 .../wireless/mediatek/mt76/mt76x2/usb_mac.c   | 10 ++--
 .../wireless/mediatek/mt76/mt76x2/usb_mcu.c   |  8 +--
 .../wireless/mediatek/mt76/mt76x2/usb_phy.c   | 12 +++--
 drivers/net/wireless/mediatek/mt76/tx.c       |  9 +++-
 12 files changed, 133 insertions(+), 28 deletions(-)

-- 
2.56.1


