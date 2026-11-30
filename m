Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D54AE606A6AD
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 17:34:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uJKnPlZt;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J6RJb/8y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Al0EjfZl3MHf59c8huSkGPBcdnyYiW0dTNMChSymcLk=; b=uJKnPlZtpfhgLjpRT0wjnB0yTJ
	2nDSSrTYJynYTWRs/WYsOpan7tGryJpOEDeNTgrrB8O/1JlJEWQpopzSc24gx3XKoAJYd6VbgNSD4
	o2DWCwBnNjdG+nPeG3HeX5Lj2FMcOa/nWD0c9gzsGCEqbuRpMXTRy6jZdIjez1x0O9+B4HGuVsxuv
	I5uFxtxEby1IX9GF/932Ty4IG3yLNX0Q38HBALoaFobtjdsARF3P4kTQRVHhGTaNwZ+J5qfp0yLCD
	x0UgsI+JRkS4T+tV6QHnSHw/PhXV18q+VoWiT7bdAOHYsYhSvQlEWeUSRyBdbTDjv0UX+b3rObl8s
	jIEymAtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5Gh-00000005Tk1-2Gp6;
	Mon, 30 Nov 2026 17:34:23 +0000
Received: from mail-oo1-xc43.google.com ([2607:f8b0:4864:20::c43])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5Gd-00000005Tgg-0N4o
	for linux-mediatek@lists.infradead.org;
	Mon, 30 Nov 2026 17:34:22 +0000
Received: by mail-oo1-xc43.google.com with SMTP id 006d021491bc7-716c0217635so12781952eaf.0
        for <linux-mediatek@lists.infradead.org>; Mon, 30 Nov 2026 09:34:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060058; x=1796664858; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Al0EjfZl3MHf59c8huSkGPBcdnyYiW0dTNMChSymcLk=;
        b=J6RJb/8y4e01xsrlKn78BXVzbqtY6/woFtw6NOhdLL/ekPObCoe6i+zM+y7rP+iu11
         qcSaptn6dvXh+L6hfhCF//hgeArnGkpnGMjy3sgIfJEP3kBcxYPNQnhJOkgzOn6e+JSK
         8TqPoiPxhuSbwCeb6VxmOPhwMAKs5U46xFIglqRvoodlM1Z8fTKzCzlQSuJYB8XpcpeQ
         aj9c63Fo1CaiT5Nv0z3P9JNAS/fht03mBz8yyMlklfTsVUc7E2+WZfc50S5b1pTYs1bT
         afAEYZ7uFewK9579Ca7/4eqHFmY2cH4gbs8WLlvi1B+4Cz+vapAXchLcUfgN0xGHbM0u
         sHwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060058; x=1796664858;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Al0EjfZl3MHf59c8huSkGPBcdnyYiW0dTNMChSymcLk=;
        b=YmG5Sbp8SDMvkZQFy62TlWg3GvpwiLHgI3sgWeU5iZzyiTMVI5oFPzUPvAim5+N7QH
         kunGGDNxD+cOeCLeU0/uagQpOUusR6Vgtp8dqF/ewCTxkxgK4+uLMZzYtCZF8NAOv6+q
         drVNY/6rz52qqv4OWhD6h3I2Usas8/ghaH2wiyIAdd1lf/KKr/GsQLL7WE+v9CSlUIdV
         S6k1hbQmZ6EB9KLLWs2CMOjnPJcBoZJNaAdXE2Vrs81pMRmJBhyoeV+ABYO1LdoVXFU4
         PVudcTSE9eE3GVDcnktmGNRN10bE2Rc49B2i+473d6at3EE5cycOoeuMWvEBD6RViUMf
         F8fg==
X-Forwarded-Encrypted: i=1; AL+hErFStY/L/ML+REm1ZDgTc4Ebc8eMR56iTlZDyPqPCtwszeNXWR2NExI9qyuUbXAXnl6D0LyAdZRanb7Yy83WiQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/ZsbcLpeo9ftzOY14vb+i39oejIfuIxqpABh2+daNPitQOMmKA
	Z7SWQPnnEa2pRaz5nsHyA2sW+DC8LWnt+4dY/Puea0DtgfE9yCuNe1a9
X-Gm-Gg: AZFdTZcAWJNeHf0hekZk6NEbMxgwo2hEGFiYK9MjYwVfE1AMdLsfSVHv7/vE3rU4Ksg
	7Wl+FPAP8iNSJucBMJdWC1OSEBstY4ff36TLTBQTumKov6gGkp99ZZ6fFjYPhnXNnmJoURTTjh8
	NHVYRWNXC6mYp2XTUQFx+sklVQpFJ0QcTDuOuWC8bFcDPezCVRExeSpUvrSb/BX7ZocjubQv8n2
	ZeFXH7kErBDXGbV8fEB8k4WEsNFR+IUYzltnH84HYjqcwOXUN8Hs8a137f39nG8AGQre4rRH5NA
	aSv9Sy8kTy/w2ONnp9AuFwAG5eMsmC6eniTEHLkOu4uuFqJh0ApiDnHpCH6cXCb4hZNObJgqvgU
	+7yQA9UzBLfgg+xHmMajAEIARX8bJkreE90mg6JFwrLzxcfTmBLQ0XfTgmGgFp27NQy196De+mo
	0JKap7KL+LabYydE2Gsw3BBDF9coBCRyDG03z/4bXjMpGG+FmiwtI5F5m8j4dNI56PGLB+L7U6J
	r0d5G8jVmcGPbmBHJOq3Wu0xfsRuf2IVRFkfzNRr/CyINrlsu8JHrOOE8AKo4MwhIg409zjAJPH
	DgPn4LDSasPNGyMI/IeFod5TZiuGLTaO2LsjTegOVN4RndSUAp2B4YAAR9X++GwuScUVgGkzGdp
	S3U9zFgH5TX1bp2HHdTE=
X-Received: by 2002:a05:6820:7083:10b0:71b:7a73:de5d with SMTP id 006d021491bc7-71b7a73e5d1mr8953048eaf.17.1796060057886;
        Mon, 30 Nov 2026 09:34:17 -0800 (PST)
Received: from [10.10.18.223] (wsip-64-207-253-118.tu.ok.cox.net. [64.207.253.118])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168bdc75sm26121126a34.8.2026.11.30.09.34.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:34:17 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Subject: [PATCH 0/4] wifi: mt76: mt7663s: less work on an idle link
Date: Mon, 30 Nov 2026 11:34:12 -0600
Message-Id: <20261130-rbrue-sheldon-upstreaming-mt76-sdio-idle-v1-0-a3eab86bbd8c@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3NUQqDMAwA0KuUfBtoO1DsVcSPzmQa0FYSlYF49
 8HeBd4NxipskNwNypeY1ALJhcbBtOQyMwpBchB9bEMIHepbT0ZbeKVa8NztUM6blBm3o2vRSCo
 KrYwT++ipp1efMzQOduWPfP/VMD7PD4ocXDh6AAAA
X-Change-ID: 20261117-rbrue-sheldon-upstreaming-mt76-sdio-idle-ce020d9d39aa
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060056; l=3185;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=w6npckWZH/Sbhi9xll6eK9zEiyPAbiuyDPuj1udbaaI=;
 b=87MZKPmR+WL8aqB+oXPIJiCcbvz9O3lOq8yEWRE4Ctki9JUQ8hDmpqY71ZXa9H5t/nd+93vF/
 jRQUOADCf27AntA3VXJzY8tEvCjVrUWSS07QsvHloy6cauiAkQAldHR
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_093419_138967_7D983D04 
X-CRM114-Status: GOOD (  15.03  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On an MT7663 SDIO module (mt7663s, an Amazon Fire TV Stick 3rd gen,
MT8695) associated to a 2.4 GHz access point and otherwise idle, the
SDIO host took about 6200 interrupts a second, and the CPU frequency
changed about 90 times a second as the FIFO txrx worker kept waking.
I found two causes, patches 2 and 3:

2. The other-BSS beacon drop that mt7615_mac_set_beacon_filter() turns
   on at association is undone by the next configure_filter call, so
   every beacon on the channel reached mac80211 (about 300 a second
   here). With the bit kept, it is now set only while associated and
   cleared while mac80211 asks for other BSSs' frames (monitor). This
   one affects the PCIe parts as well.
3. The SDIO status worker was woken on every queue pass, with or
   without completed entries. mt7921s shares this code; I could only
   test it on mt7663s.

With both, the interrupt rate falls to about 3600 a second (and the
status worker's wakeups from about 1100 to 200); association, ping and
a 40 MB download behave as before.

Patch 1 comes first because patch 2 makes the beacon drop stick: the
count of AP/mesh/IBSS interfaces that should turn it off has stayed 0
since 2021, so without patch 1 an AP brought up on the same phy would
keep dropping other BSSs' beacons. Tested with a NetworkManager hotspot:
MT_WF_RFCR bit 11 clear with the AP up, set again after reassociating as
a station, and debugfs refuses runtime PM while the AP is up. I could
not check the AP's beaconing from here (no 2.4 GHz receiver at hand,
and the world regulatory domain doesn't allow a 5 GHz AP).

Patch 4 came up while trying runtime PM: switching it off through
debugfs left mac_work stopped. A related question, without a patch:
with runtime PM on, mt76_connac_power_save_sched() cancels the pending
mac_work on every activity while the chip is awake, and on this idle
link mac_work then never ran (0 times in 20 s), so the survey, MIB
counters, SCS and the tx status timeout stop. Is that intended, or
should mac_work be cancelled only when the chip goes to sleep? mt7921
and mt7925 have the same pattern as patch 4 in their pm_set debugfs
handlers; I have no hardware to test them on, so I didn't edit them.

These patches were written with the help of an LLM.

Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
Ryan Brue (4):
      wifi: mt76: mt7615: count beaconing interfaces again
      wifi: mt76: mt7615: keep the other-BSS beacon drop in rxfilter
      wifi: mt76: sdio: wake the status worker only for completed entries
      wifi: mt76: mt7615: restart mac_work when runtime PM is disabled

 .../net/wireless/mediatek/mt76/mt7615/debugfs.c    |  7 +++++
 drivers/net/wireless/mediatek/mt76/mt7615/mac.c    | 32 +++++++++-------------
 drivers/net/wireless/mediatek/mt76/mt7615/main.c   | 28 ++++++++++++++++++-
 drivers/net/wireless/mediatek/mt76/sdio_txrx.c     | 14 ++++++----
 4 files changed, 56 insertions(+), 25 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261117-rbrue-sheldon-upstreaming-mt76-sdio-idle-ce020d9d39aa

Best regards,
-- 
Ryan Brue <ryanbrue.dev@gmail.com>


