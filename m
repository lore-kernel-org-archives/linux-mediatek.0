Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7CB6606A31F
	for <linux-mediatek@archiver.kernel.org>; Mon, 28 Dec 2026 17:36:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YlTEVklT;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=HPz2pKp5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zi88tGNl1aarLOYZFfohOQZJd95vC27FNyRgmPmzsec=; b=YlTEVklTieyMnP
	ZzMbtwDSfYuVbPEb66Mi2bm4MiyMi5/PbX8v8sWOhTh6bFw+hjUjDyHBrLU3lMOVE9W66Q+xIPKBy
	gQbDxXc0JOtQ71inVToJLAiczpxvKBNkQIdLkrErzLW0VukD8h4U8yuq7t3RwZ+/mYY6l5Bxp317S
	altlypW02nGk4uNV0cwcjPzswykvRQ1VNf7q9Kp9vU0y/1Wfy4ZXeWZWELOydfHprgR4Pu89EXTwd
	h5DzMXGzJJBz4KVX893Rs4tKHeJqG1O8c2lUCln2Dkkr8ziycLFZTF3IdiV8X7JZ6mzLRdRdTU/dn
	TFRTiUjD5b+Xf73b3Nhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEeE-00000002fbe-2ILy;
	Mon, 28 Dec 2026 17:36:38 +0000
Received: from out-90.mta1.migadu.com ([2001:41d0:203:375::5a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEeA-00000002fb3-0nYw
	for linux-mediatek@lists.infradead.org;
	Mon, 28 Dec 2026 17:36:37 +0000
X-Envelope-To: linux-mediatek@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=j88uhdoUYN34DUlFbSRqxhrjVpANGd1xkrBJK3J5ZoI=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798479390; v=1; x=1799084190;
 b=HPz2pKp5Qf/3yAePtpR2eMS89ZYCmNEjtVaY1e5HNQAE6NLESr/yeis6G+I+n3QhK5KHMqln
 I9JnrP2u6Pe9RhKxrSRNA+Xx3fW5yxBfeRBT5Cj5WFmzfoT1xwQEdgiBZqalsrX6YCRf4xFQ/L4
 r7rSgrYNODAwK9Z0f4f4vDUlFJRAciewkCyWZiutXK0C8qrbhZyU9gJZeJhn1KhBI0IT4ySVRkc
 IEirQrtGpowae/s5/wWZNcTM8b+s4CnuKUCxr1SQ3TmJVrc7xiWEECPZ6+jKqXLRhCssOsqvAxz
 i8PDY0auViG6EV8UuojOS11Lp+zIEdTnPPDHHkdWNd1PA==
X-Envelope-To: linux-mediatek@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id f142cd7ef700d3d7;
	Mon, 28 Dec 2026 17:36:30 +0000
X-Mizu-Trace-ID: f142cd7ef700d3d7
X-Migadu-Flow: FLOW_OUT
From: Devin Wittmayer <lucid_duck@justthetip.ca>
To: Drew Noel <drewmnoel@gmail.com>
Cc: linux-mediatek@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-firmware@kernel.org
Subject: Re: [REGRESSION] mt7925e: ~100ms latency stalls with firmware 20261126113102
Date: Mon, 28 Dec 2026 10:36:23 -0700
Message-ID: <20261228173623.9144-1-lucid_duck@justthetip.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228035800.92610-1-lucid_duck@justthetip.ca>
References: <20261228035800.92610-1-lucid_duck@justthetip.ca>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_093634_941436_5F7E1080 
X-CRM114-Status: UNSURE (   5.29  )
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

Hi Drew,

If you haven't tried the patch yet, please don't put the whole 20261224
firmware package back for it. You noticed it changes the Bluetooth
firmware too, and two people have lost Bluetooth with the new one [1].

Stay on the older package and add just the two new Wi-Fi files:

  sudo mkdir -p /lib/firmware/updates/mediatek/mt7925
  cd /lib/firmware/updates/mediatek/mt7925
  sudo curl -fLO https://gitlab.com/kernel-firmware/linux-firmware/-/raw/20261224/mediatek/mt7925/WIFI_MT7925_PATCH_MCU_1_1_hdr.bin
  sudo curl -fLO https://gitlab.com/kernel-firmware/linux-firmware/-/raw/20261224/mediatek/mt7925/WIFI_RAM_CODE_MT7925_1_1.bin
  cd ~

Then reboot. Linux looks in that folder first, and your Bluetooth
firmware stays as it is. To go back, run this and reboot:

  sudo rm -r /lib/firmware/updates/mediatek/mt7925

If you've already lost Bluetooth, go back to the older package and shut
the laptop right down before turning it on again. That got theirs back.

Devin

[1] https://lore.kernel.org/linux-firmware/CAEu19-TQCOLcb_=4WgADC3PGcUdg1G=KaS9LJxJb=z0_Ms7_xw@mail.gmail.com/

