Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D8D606A698
	for <linux-mediatek@archiver.kernel.org>; Thu, 24 Dec 2026 18:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aZmffcJj;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H7gAkXJn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/vhjV1TP4Fy9dQedkpEgUlVvEwTC6KeaK2vEgtWsbCo=; b=aZmffcJjRwjYtDl8GlNZ/dMXT7
	vq1SpD6g2N4sxkn9ck9mhMk0C/DCMQjOzSPWaPle5vBBhYih2YZT9/pU7QJPur3C1n5Z+gmx6+Fdq
	EWyn5ZIsAMNWML0FjI0JS9cHBKjgAzTw0/RIwx64y8y2rmo4X6m071/R6PBnrBdUHjBF7GXkADRsD
	FWDEOv9VpSVnhHZxuHCxSbWb8bsCtp6oMLowZL+cQk9/1ryHnbg1BuMxYQvg0oqqS+m4IVBuT8Iak
	PQBy5wcN2PzJ9+9EYPMRkP6RT9kwDMejR1mbGj4F+9ZVVPbvZQKCHjrNgO0S1szwB5Tojf5gEIydY
	P1Inm4xg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgnmw-0000000Fcku-0cXY;
	Thu, 24 Dec 2026 18:43:42 +0000
Received: from mail-oo2-x03.google.com ([2607:f8b0:4864:31::3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgnmt-0000000FcjW-0BMR
	for linux-mediatek@lists.infradead.org;
	Thu, 24 Dec 2026 18:43:41 +0000
Received: by mail-oo2-x03.google.com with SMTP id 46e09a7af769-866a9a463d6so213457a34.0
        for <linux-mediatek@lists.infradead.org>; Thu, 24 Dec 2026 10:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798137818; x=1798742618; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/vhjV1TP4Fy9dQedkpEgUlVvEwTC6KeaK2vEgtWsbCo=;
        b=H7gAkXJnFHULXEnCymsDJMMpYuK6UhMvB2nk+f1ty3P39d+aaSylfPOSvgJgjEAvvA
         g+SxJGD3lt97j0+ctTmjqs5S4C6xj+ZfUHPgqmCjHPtsdvP15Z1f747IHKQCbTi9W2FP
         G4HqwdlDDmME+Z4Aopm0rTjIw/H8rCudV75tlP+c1moJDUp9uY0q7QhWv0gQuwDG9IIV
         d4Qi03iupr8NXlPeHo6mlWwFVg6TFYeXJBS40iaMNd+g3XK2nUJEzAAMAoJZj+pwy0LB
         Et11T35hqhUGU6Xx+Q4rG/OgFbgf8MO2uIk24Rq8qRJHDI/xaLeTx66CRr0SKJ7RfKl6
         zvIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137818; x=1798742618;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/vhjV1TP4Fy9dQedkpEgUlVvEwTC6KeaK2vEgtWsbCo=;
        b=mOyNikOeofWz2lpN0gfs0+dHy9K5Iia99V/xpsjHlQhDoGblt6mzH2fDO5bvbxWILh
         4HBE0Pjd2sZr2lZr9P7+KkYCgiYo7dhCM6SfXBLjJ+KOSxuXJN1abPxDrMPI2elFFXBR
         E/JAg38FntrDPHaCpda/Gn8PG4jwH8u58bO1QEJnYIuoWxRLRXVAUbr9Kv0mkV315U7Q
         CIZyVaZliT+c326BGZzliNEqnyWNXSJ0+BeLEMI6oEFZq24vu/CE50aKf+A/908WlAPZ
         n9Emv/ecJ4cLZUs4WhoYBYpVukCEx3dR9kp61HRTpdp2uOaHF3JG5AXkORvCjt2mnhUd
         CqaQ==
X-Forwarded-Encrypted: i=1; AL+hErFMTMRJXk0nCOr2qYQ4Y7S4aSyvNTuFd2EGgrEBio6WVnBhSKGSNTrSeBr9wTHFc1nHtqY7gAolt4BSpu5xmw==@lists.infradead.org
X-Gm-Message-State: AB4q+uExgs/0M07H0+DBi1WJ18XB7xGp2YDuRay4rt5r3ZFlycjACaXb
	3qv1a7qPyMK8UFTJLPp3RUNyb2HYVDgGYoY49f/4QHAX9ay8PuHh6NBg
X-Gm-Gg: AZFdTZctdZ+hnQk7Io2kxcogyWZ89NqsdXr1aSBBI6Ldq1+D8L/FI7n2PhHLxR5/owu
	qralBsU+UnkS8+Ff3+yO0l743VimYWJL8kng7Cl1owigJww+QiSt7GUYyPoCoYJgptCOlFtLQhV
	//GXlDM1BCAnV8oF+bw6RMk+wYIGhYgSNl7ftmgLzVVi+gFEwk+fm4mJTxR0Whk5X7IgFYGMbY0
	5zOYSYUNYQ3NU2gTxgwE5Qd4ROzZPAqMW1gOXeU7Ux8grkePk7dsoYcH6BEvg+L0YN9aS6tZWpl
	WNWPNMn36m9gFsDC8uOcs08161U/ACLWPXx8vZGBgfE/jK+hLU63BsxrzCCLk2CGMKYMkcGSEGg
	6QfkxgHcNYnTfcWjFp+aNY3MVWQKlFEESMpeMk09ZxFHXNr0U+ScN8RYstd5fX/FLXADYfI83kE
	tTSbvywdoBEgtEyznbrA3/bZi2nBd79aUn23w2u6m0i9J8CPQ/Boc2XBBkitlLgNy1mQZyhOKwL
	PKgVLRvcpHv+6jvvJ2jyLMciTPWASEmN+q39Cq5HLk+VXPx5419awtBzCjlirrJkf5JOOtTo5O3
	wjahZcCbDhunZ1KGpgoEdCJNTZkS0H5d/3nCSSuTTDNeNoRRjlnGGQWscRVbwx8c4fCefYWtXOv
	IqA==
X-Received: by 2002:a05:6830:680b:b0:866:746f:ea8e with SMTP id 46e09a7af769-86683fe0727mr5429039a34.5.1798137817865;
        Thu, 24 Dec 2026 10:43:37 -0800 (PST)
Received: from [192.168.0.98] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1bfebcsm17808922a34.12.2026.12.24.10.43.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:43:36 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Subject: [PATCH v2 0/4] wifi: mt76: mt7663s: fix system suspend with WoWLAN
Date: Thu, 24 Dec 2026 12:43:32 -0600
Message-Id: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-0-1ee107d895d8@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/5XNSw6CMBAA0Ks0s2YMrchv5T0Mi0JHmARa0gGiI
 dzdiCdw+zZvB6HIJFCrHSJtLBw81MokCrrB+p6QHdQKTGpyrXWFsY0roQw0uuBxnWWJZCf2PU5
 LkaM4DiirzOQdttZcXWFsUZYZJArmSE9+ndujSRQMLEuI7zPf9Fd/j9HlX8+mMcW0yinXWXrTt
 rr3k+Xx0oUJmuM4PqvRsbnmAAAA
X-Change-ID: 20261119-rbrue-sheldon-upstreaming-mt76-sdio-suspend-ba23d72a7884
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Deren Wu <deren.wu@mediatek.com>, Wang Zhao <wang.zhao@mediatek.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798137815; l=1995;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=yt44eqIz0gYepypJlnr0ennsosFIGZuVGP8zxIP99Xo=;
 b=V9JMJyrFowMuOPW6+WgxeIZWoZRilA7Xw1jmgf3xv9hiB91ZTLafiXIYd715tC0BLGoUfYuAR
 jrOZh8K/IJSCyFAyVfYls2J9gvC//VVpvHGXjtveN9u9k9gLwZvqGb6
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_104339_140087_D7B0AB48 
X-CRM114-Status: UNSURE (   8.94  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the MT7663 SDIO Wi-Fi module of the Amazon Fire TV Stick (3rd
generation, MT8695), suspending with WoWLAN either crashes (patch 1) or
hangs on resume (patches 2 and 3). Patch 4 restarts a worker that stays
stopped after the first resume.

Patch 1 touches all SDIO drivers and patch 3 also mt7663u; only mt7663s
was tested.

Tested with 7.4-rc7: four WoWLAN suspends of 1 to 2.5 minutes, three of
them started under traffic, all woke up on a magic packet.

This series was developed with the help of an LLM.

Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
Changes in v2:
- Patch 2: unpark the TX worker with the others, before taking the chip
  back (Lorenzo).
- Patch 3: clear MT76_STATE_SUSPEND only where the suspend can fail, and
  check it only with the mutex held (Lorenzo). Set pm.suspended on
  mt7663s, as taking the mutex would otherwise wake the chip up.
- Add Lorenzo's Reviewed-by to patches 1 and 4.
- Rebase onto the current mt76 tree.
- Link to v1: https://lore.kernel.org/r/20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-0-096e614051a9@gmail.com

---
Ryan Brue (4):
      wifi: mt76: sdio: initialize the wait queue for all SDIO drivers
      wifi: mt76: mt7663s: park the TX worker across suspend
      wifi: mt76: mt7615: keep the rate and stats works off a suspended chip
      wifi: mt76: mt7663s: re-enable the stat worker on resume

 drivers/net/wireless/mediatek/mt76/mt7615/main.c     |  6 +++++-
 drivers/net/wireless/mediatek/mt76/mt7615/sdio.c     | 20 ++++++++++++++++----
 drivers/net/wireless/mediatek/mt76/mt7615/usb_sdio.c |  6 ++++--
 drivers/net/wireless/mediatek/mt76/mt7921/init.c     |  2 --
 drivers/net/wireless/mediatek/mt76/sdio.c            |  2 ++
 5 files changed, 27 insertions(+), 9 deletions(-)
---
base-commit: b0ffe3371ff338fd83774abd412bf7fa66740f37
change-id: 20261119-rbrue-sheldon-upstreaming-mt76-sdio-suspend-ba23d72a7884

Best regards,
-- 
Ryan Brue <ryanbrue.dev@gmail.com>


