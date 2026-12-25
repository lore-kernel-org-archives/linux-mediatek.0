Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C3A6606A31F
	for <linux-mediatek@archiver.kernel.org>; Fri, 25 Dec 2026 09:21:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YIhYCdMe;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iQyzwucl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+C2I9N+NxOHslU9PXUJt7VOzMgBNYIQ5rmHf9oHmIDc=; b=YIhYCdMeKTTNPpdzOhg35udqlT
	6kPPhFMkue7+yIovbrh+PlddI9lDeq5UU3oNObK0c3mYmNtDxuWZlr8jtZFP921WoqWDjHFuM5MRX
	usgkBhty5wr4R4UxHeaCNar8qCVVnr3FEBTg3DUmTw1eukmetZnNpH1NQfG6IFFVElM4+Kvfqefa0
	dvfAgOaTdLMOwcjGW6LGS4WBP7H5jXfDosP/R2QEAKCWlEWFgrAs2fSUjB9bUJx+gkps1cBWsr5jD
	xR8Y4yMNT/07zaK5kM9gEmHvLjm3V90D6nJxq5tZiQJaL8ZhIwfRMIEt85X4PU3+5saeDuXl/XdZD
	nACfp86A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh1UO-0000000GBQc-28BF;
	Fri, 25 Dec 2026 09:21:28 +0000
Received: from mail-yw1-x1130.google.com ([2607:f8b0:4864:20::1130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh1UL-0000000GBQI-1Zss
	for linux-mediatek@lists.infradead.org;
	Fri, 25 Dec 2026 09:21:26 +0000
Received: by mail-yw1-x1130.google.com with SMTP id 00721157ae682-8b92f9a2d8dso15513257b3.1
        for <linux-mediatek@lists.infradead.org>; Fri, 25 Dec 2026 01:21:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798190484; cv=none;
        d=google.com; s=arc-20260327;
        b=sA6pbn7L/4XXjOXhv3fRGHuVIc2WCkMX70mFaRQVm8nBiZALDqbLh5+fSa+KEwlr6w
         8m87zUWGheJkrD/AS27TaQi+O9fHcNq5VdOSZ920dYa3HAlih/NkR6Vtsvt6+ZBSxdib
         jxbTOuhZ57faXIZM342HtyAURRZSPxFXDjJpjSVEVKTbh6PkwyBrXOvEnlMCwJzbPhVb
         5NnaKhXBtBOR2TYa4qTeHVIHBM9H6TDsTo5m09QHGc3W7xTDm3onwUtX8K+KBC4cuXAW
         mB4nCS5103XYAwYDjoWWLNi/qGN47EYoKJkfuyOdfN7zBPDzu3FcUO9wrv5bqk4YMzAe
         qFWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=+C2I9N+NxOHslU9PXUJt7VOzMgBNYIQ5rmHf9oHmIDc=;
        fh=8+69DiREZfANOFgRwtASBwvbR9jr4yJ6txCTeD/tJmY=;
        b=rfXK0fRP6bHEINSr6g117ICcRqlfmMJLdVg4fPxBA/kIWdYDnc23u5j0F+rGxQFRWe
         ncPv8nPOb4vV227op12XgdbTHWTI8nwSkuqrRXWkqwVPF3ecvUui+JjT0iSETr4wePdU
         njXImFsmX8QgYZVoGorGdK1qPNa0g0vbqJoMfGW/EkyUVaksP+jLN+OLIeb+ge7Jxm6g
         5WuMexIdj9xqH7OIfy9DSIP/b+NJz6/1Ke8RAS3zMdfmord7MWO7IUq5O6gERn61mUip
         tfc7G3q9+nvvRmtIEwCN2jhn5hrmesaWd8urI0tKP58NbdbFRcjXTSsP7K2ewOQacgnW
         hZlQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798190484; x=1798795284; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+C2I9N+NxOHslU9PXUJt7VOzMgBNYIQ5rmHf9oHmIDc=;
        b=iQyzwuclcpz/aUUja/EDgFJrNrVAd4qhQX2aydxfvxnMcnHx8wKVUBNNCi4KdfK5je
         xrtu5n+BunoNXi3XbtU23/yooYdlgjUNgD9pT1RXx6mj2LmIMQ4f8/08q9m5CYzaoV8Z
         QVT0KgdgsF2VqUK8XVcGDqaO+4Wma78GbKaHTTi9xMX7/4FHK6lWMYUMAgY2iZ4AdD+Z
         nip1iaQL768L6yWA4KR5n3LFYH5zkPtE103Pc5SMnmwhikf2UMF1ATGhHr7b2/yO8h6h
         ocI8PUS1JtzlynjAmnJUAMCWvqQnA7p3K1/O4+2E315kDpJJw01JWPWO7O0cbdn7phEp
         1rzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798190484; x=1798795284;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+C2I9N+NxOHslU9PXUJt7VOzMgBNYIQ5rmHf9oHmIDc=;
        b=BlLpDtjGS681a6XOfwEjmM2OJEfN3NxiprkOmlntle3H6o/nS+Ffoulx6eMsIJuw9s
         ssmd67xMlnfq3vtmEfnfvswPnIel59lHA3QlGnIA815dL0Hn+4pwOH9issYqxOSyu7hs
         V/rt0NywBz5TGttN9a8ECDbdTh7xdiitxEIvSfr3CtYefZf+1GWczeMXA25lWv56HNHR
         7tMRbJji/c/9WvhGWZ1ioVa2bhJPHl/jiC5SBGFJIdno2WUgCbaYb2Mt2iBzYqi11YEK
         6lEEIYfZ/p3HvP6+d7HyVr34X+RIxG47IT1J0wCg0NWIdso1RiizZF0+wmZdZZTrwUyg
         sQKw==
X-Gm-Message-State: AB4q+uH3kSABueibapOFXlrw2Go7Qt1JBBuTCq7mpUea//jSAAwpRXyp
	wavc+kz+KcEqj4jhsNvi0h6AYx1FGqAHm8Gdvz0uar8ZgjhZyUXAOAGVvtmJgjuFe3S9ufzv83I
	Oj3r0oLzTQKC7X0X8OLOOCzO7pNEvXuaaV9qkHsLlBw==
X-Gm-Gg: AZFdTZcMz6hEoZDeU2ORxrypxA6BXHIumpQ4/AlAKNtKpYtea7RhwDfVv91qmjgDZV2
	wYIqng6HVWuXqq50K3W9l4ZgGFTwQnL/3JlpGCGKtmz0kTX0FAIDW5pIGdyPovET4Mi19W21jIS
	oh74FrinPuUaZLUIl2uts2HCO53N3SS0NlKJLRXJua6K7csIFEi0b9+6FbWQSwPLdKGuBJm3CbL
	lA2Ukgn1g08xnL04fX5BFzZtf3x64YECBvB94apGLUOH4xWm/uEsCCQkvXwQyoNpagloi2l3c22
	HLMm/6ROm4+xZ9AIN7J9HEAVrr5sbcrCrr9RDeX26Gw87B6Z/bov78P+d8UOABt48BwXoIpaxma
	yjrKDD+jDQcXn0dsQ7hfHAWCWdYfdDHQJk6bPTMVHrdz9tw9f21s+DS65UEprtbS4uN7GUy/N6E
	PS
X-Received: by 2002:a05:690e:4197:b0:681:f9ec:9af with SMTP id
 956f58d0204a3-68208c0b13bmr3421988d50.29.1798190483790; Fri, 25 Dec 2026
 01:21:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: amr 313 <amr313ma@gmail.com>
Date: Fri, 25 Dec 2026 12:51:13 +0330
X-Gm-Features: Aa3M54oe33CntElQIk_qRh1r-yGpUKPFexE-OqntnoqJDstYn1gnwayJzl_viys
Message-ID: <CAAtUZAAg3Ypexpifwi7LBg85WgjvcRz3UCz+LBBhuZCsWR3VNA@mail.gmail.com>
Subject: [BUG] mt7921e/MT7902: Wi-Fi stalls for up to 141 s during Bluetooth
 audio on 2.4 GHz
To: linux-wireless@vger.kernel.org
Cc: linux-mediatek@lists.infradead.org, sean.wang@mediatek.com, 
	linux-bluetooth@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_012125_444039_2D32DED1 
X-CRM114-Status: UNSURE (   5.60  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On my MT7902, Wi-Fi on 2.4 GHz becomes unusable while audio is playing
over Bluetooth.

System
- Laptop: ASUS Vivobook K6604JI
- Wi-Fi: MediaTek MT7902 [14c3:7902], AzureWave subsystem [1a3b:5520]
- Driver: mt7921e (in-tree)
- OS: Ubuntu 26.10, kernel 7.3.0-23-generic
- WM firmware build time: 20251212032127
- WLAN patch build time: 20251212032046a
- BT firmware build time: 20250826211444
- Bluetooth headset: Soundcore Life U2i
- Link: 2447 MHz (channel 8), 20 MHz width

Behaviour
- The problem does not occur on 5 GHz.
- It does not occur under Windows on the same laptop.
- While audio is playing, replies from the gateway are delayed by many seconds.
- Latency recovers when the audio stream appears to go idle, and
degrades again when audio resumes.

Measurements (ping -c 50 to the gateway)

Bluetooth off:
  50/50 received, run time 49 s
  rtt min/avg/max/mdev = 1.703/14.565/459.419/63.853 ms
  Most replies were around 3 ms.

Bluetooth headset in use:
  50/50 received, run time 205 s
  rtt min/avg/max/mdev = 2.176/16391.126/141253.722/41546.437 ms
  icmp_seq 1-5: 137-141 s
  icmp_seq 41-45: 21-26 s
  Low-latency replies in between coincide with pauses in audio.

A similar report for MT7902 with A2DP on 2.4 GHz was posted in June 2026:
https://ratatoskr.run/linux-wireless/2026/06/17183065

I can provide more logs or test patches.

Thanks,
AMR313

