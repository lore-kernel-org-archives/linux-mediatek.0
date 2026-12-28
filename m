Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D61FD606A31F
	for <linux-mediatek@archiver.kernel.org>; Mon, 28 Dec 2026 17:36:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nMAhJWwz;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=o0VhfoML
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5zRP/P6RF18HImKdWD+cOXxwHytsx62ZjKrubTSmcKk=; b=nMAhJWwzAoazX9
	oMgTP8aL8bkfO7jMhWO72AC2bd21cJThKyRCeMuLBo+mMe3o55S0rSi6k8BFfWocUKKDt1V4X0jk8
	jyl93AYsqUTYgExhzjQNHNw3OmsMKcxZ4EOqmuuPKbOaJF8RsshtWz7tT96FwTG7fdxZu71bFIhcn
	B0Ug/7UyAi1w/WGrNmHVhM0hH9NFCNH4k/KuPDE4VZRrvv1GC/PmfbvEoizjmq1rVAGC4YjkWvm3x
	m8otvwBhdCCVrMM+LuMV5ZZdGLrz9vdDYP2600o9rkaUsbEkVny6FeK7MAyur2jRMIAFVxJ9L/9rn
	dFjQjsbPXoD0tv5TsgVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEeK-00000002fdR-2VW4;
	Mon, 28 Dec 2026 17:36:44 +0000
Received: from out-93.mta1.migadu.com ([2001:41d0:203:375::5d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEeG-00000002fbu-3y14
	for linux-mediatek@lists.infradead.org;
	Mon, 28 Dec 2026 17:36:42 +0000
X-Envelope-To: linux-mediatek@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=tBbZeOiTwr33rzqJEKcyunmCRE6fBPzTSlot/+PjwD8=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798479398; v=1; x=1799084198;
 b=o0VhfoMLd6OYX/hhNCvPfiTORLgjwEYqDxe9x7RBHw4cjnft3M0CAKUOQk0SpRhFIqke0Mjp
 m2WZ+gy/rsGyPpEcOy6jbde5mOuY8/5alzyPHqYWnr4Kwqsqzx/jP2khi/EYn3FRBRsgGsbFlT3
 uyEvwhoyBmiFDZu6vJPL6WH7P2YnAmcpoVC1ne9POVGiHIj4955kMevjeSDZj+fIyjcq0qwo+is
 Id0tI6m9KQ3MBotvvrW496SNCxZLaN++Drw5eL8iR1YhrG7oDK02uCGWuB1eYeXHh/XtEYC3Bsx
 dibggV5ZhYaHeb0LIUEsqz6LMXfCklTCzXf8s0W2rnsOA==
X-Envelope-To: linux-mediatek@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id bd91137c4b3b9f72;
	Mon, 28 Dec 2026 17:36:38 +0000
X-Mizu-Trace-ID: bd91137c4b3b9f72
X-Migadu-Flow: FLOW_OUT
From: Devin Wittmayer <lucid_duck@justthetip.ca>
To: Jared Cole <jaredcole@umass.edu>
Cc: jb.tsai@mediatek.com,
	linux-mediatek@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-firmware@kernel.org
Subject: Re: [REGRESSION] mt7925e (14c3:0717) Wi-Fi connection failures and slow downloads with linux-firmware 20261224
Date: Mon, 28 Dec 2026 10:36:31 -0700
Message-ID: <20261228173631.9158-1-lucid_duck@justthetip.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228053625.95448-1-lucid_duck@justthetip.ca>
References: <20261228053625.95448-1-lucid_duck@justthetip.ca>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_093641_393156_C26AF76C 
X-CRM114-Status: UNSURE (   4.73  )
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jared,

If you haven't tried the patch yet, please don't go back to 20261224-1
for it like I said last night. It has new Bluetooth firmware in it too,
and two people have lost Bluetooth with that [1]. Sorry, I should have
caught that before I wrote to you.

Stay on 20261124-1 and add just the two new Wi-Fi files:

  sudo mkdir -p /lib/firmware/updates/mediatek/mt7925
  cd /lib/firmware/updates/mediatek/mt7925
  sudo curl -fLO https://gitlab.com/kernel-firmware/linux-firmware/-/raw/20261224/mediatek/mt7925/WIFI_MT7925_PATCH_MCU_1_1_hdr.bin
  sudo curl -fLO https://gitlab.com/kernel-firmware/linux-firmware/-/raw/20261224/mediatek/mt7925/WIFI_RAM_CODE_MT7925_1_1.bin
  cd ~

Then reboot. Linux looks in that folder first, and your Bluetooth
firmware stays as it is. To go back, run this and reboot:

  sudo rm -r /lib/firmware/updates/mediatek/mt7925

If you've already lost Bluetooth, put 20261124-1 back and power the
computer right off before turning it on again. That got theirs back.

Devin

[1] https://lore.kernel.org/linux-firmware/CAEu19-TQCOLcb_=4WgADC3PGcUdg1G=KaS9LJxJb=z0_Ms7_xw@mail.gmail.com/

