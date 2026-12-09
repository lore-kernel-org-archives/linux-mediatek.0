Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 515F0606A31D
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 09:02:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0tO4LyCe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=i2MCwb7a;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hs7it4MA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Y/pMxj4j5X7aWPgOt5X2s1SuElI0lL7ZOKpKiuQxKyk=; b=0tO4LyCeco4vBeHit9149WE378
	udKcpIoIQMK6LQG7VeMh/lO455MN6vqUnKJJnrc/5Oi2NzZ4cWGAPpScoxULY6UanVVWjpWKunq65
	eI1XrEyUxZFXvxwlovINGnZuAZUoz7Yym92jgq1SGVp1KyBmuLIlz2gYPRKeH5RuT0VbCP+Mn4GgK
	FhXb2zvfgF0vMGXmc5Cs2jNaGf7NuihN7OpsmQcUcqyWeqAy5Rx+EsJDX+/iGjpSUm17W7pIRDijg
	7cPbVxi8Iz35aI6wSZSw1V7oqYuU62LOqWzPUTGJAn/PZAfKIFEN7hXFMuc3iZ8JynAnjtj/kyHfO
	Av3rEQPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDYp-0000000BJdx-473B;
	Wed, 09 Dec 2026 09:02:03 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDXo-0000000BJRJ-32z2
	for linux-mediatek@bombadil.infradead.org;
	Wed, 09 Dec 2026 09:01:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Cc:To:Subject:Message-ID:
	Date:From:MIME-Version:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=Y/pMxj4j5X7aWPgOt5X2s1SuElI0lL7ZOKpKiuQxKyk=; b=i2MCwb7aLZjOm7TMTNDkm+odK5
	jy0f+Rjc0u7W7zRbGAKisHFKPo3OSi819SZIrYCloP2cTT/+96Oqt3IvAO4u+7L2bbrBCIuUYEkwp
	8ZZjqfAZjLKg1P6g3KERu2pViRCXUAVSp9lei5mrXo+ZN5v5VTNEhPpcaMGG8WVQLLT4VJB8cPt+D
	3L2cCJrlVP5E24t2sBr4yoeL0MuBEC+LX3rFeHEZUl19IlotBv4EFmomJxbrPEg6isTHafhyJ0V+7
	MkTalXC33esBYUAg85G7kVicO0zfEWsQ4pzhYocEeJDh5bSIZa260GG8RL1Vj41LWBBD54lLEpgY3
	DIaqxZvw==;
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDXl-00000000Wwy-3DgI
	for linux-mediatek@lists.infradead.org;
	Wed, 09 Dec 2026 09:00:59 +0000
Received: by mail-lj1-x233.google.com with SMTP id 38308e7fff4ca-3b03815c0f9so4588021fa.2
        for <linux-mediatek@lists.infradead.org>; Wed, 09 Dec 2026 01:00:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796806854; cv=none;
        d=google.com; s=arc-20260327;
        b=NFT42Iq1rIfJ6sq1HWqnGc53UQ32r7rHWHrzQ/Ca2F0NJSx07DVhRX7d/xMeRl4Ifr
         rtNRt5ulSCL/5+nwbWbCPp4l8d5xbCnk+myaaYdqnWH+oxOe4bD8ejnN3lSmL7KJ7O0E
         P6G5HUbMQxQB3/eIKbgK603RLwQxzRx/36JJRGJ9UYqCuyulquqh7SiRuWMrktg+oArW
         JXmpRvLhQ08CJyA3H/rP23fVb/+/QUV55mIefoXpk//wBZqjwHbtQArAafyJoPWkQm2L
         8HUGdG6ZprczRI2gFB1xsXtGgJQ1T/2ASBta8FDTGjT6nMdRTSIaMp4XQnu2jo+Jw8f/
         fh2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Y/pMxj4j5X7aWPgOt5X2s1SuElI0lL7ZOKpKiuQxKyk=;
        fh=PAKTvKqRsTOR6Az5HURC4SQqQOxIhv11dhbLQKUA5fA=;
        b=RSDrEOzpgKrhPLFlwhcHyoIUcXK+ciyfCqCDP0wU1bY0FqMtzJU8u2+O6ZzrS5Ouq1
         UknzjU+bETjVz1BG+NXqILP5bURKF/rvkinQs6yenZEp8ynZe58+dJ9SueOAd7yKX6qD
         bvfpBzTDt9tzaxd9UQsNKqVimtL0IQX34Ud926fBfJknlyF8+2l/z3upTZMGIbtTSCKJ
         3VDd/xqMqI7XSfqJftYxhjoZDQEBVVFYfVXniI3Wi8qOeiDt/S6IYZ5j5DRNRDHSLvog
         yo0O3dSGzoHSLlSF1/g0YbOf6e4XWn4tnFxvE7BCQGaopa0Yo6mwfjex5he4gYT3mGka
         R7yQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796806854; x=1797411654; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y/pMxj4j5X7aWPgOt5X2s1SuElI0lL7ZOKpKiuQxKyk=;
        b=hs7it4MAYdmprC0gOyUsleYRMUjqrLyrDpEUdw1rUnNPzoFydAqIm0J+IWq2FI87T1
         /IXvIuRH1WwgTtw6o3y27xjpvejI6XtPA4GTN65fDj0hfV96m3zkEOskEg4zm+ucybVw
         w7K9qr+6TjQbTalsceSDAdhrU/8i7mEecktQX9f/uCpqaM1zW6cz7ByLbFpJbp7XwMrr
         Raqjey4SOXD9rXwMNChgrGxGJ3J0n+fsmED7qw2WbycT8mjRnXxU3itqnOESgZHIXVU2
         w05PHwi+juWkxJImA6BahdqsxWHjGC7F3mY/bAiXSIn1ed6VBADYp8FOBerytHpzV6Ua
         /7fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806854; x=1797411654;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Y/pMxj4j5X7aWPgOt5X2s1SuElI0lL7ZOKpKiuQxKyk=;
        b=xf9qHQH7TdlIXwsqfLL0hBxpdZDxVUCAyk+KaxMBR/JM5Y17DS7vSgU3BJVjAqhClz
         UU33b1spEqgn+Pd8iiV39PKofbup+wxvIFXb1bwO0f3eyEz7UqaoYsIJ/J9rjEnmgJv2
         y/z/fGziyFNthP59vmo+reSezMBc4hR0wC4iUMQE3QujOKNybI08HRxmDVgAuE5tVdBJ
         ZZkFfjxZ4dNSPWgG2N6wwJlnPt7b5MeQks9q4YfsJ5C7RFmcqle9HOsH8VtJ3mjYsjSj
         93MBjbQYN/yn1UavhwgnumhzASC9TePuKt264R3uG7KeQHXsDfemPnrDE/EwjNXpZLAR
         PvWQ==
X-Gm-Message-State: AB4q+uEAT1F9rtB2g73GTDdW+OHw2szJsgy5Xt8sXFLlTp7romkMV4pg
	TBZX0CHlac5zZoE388WreB58TUZ+HP83uGX/+l+snlec1EaZJYSuuV2g8s//AiZ+Cs+ZG8u5f41
	m8qCGG4gooRlMQp10bqFuqIFVuY3cEgA=
X-Gm-Gg: AZFdTZeJDmGrTYXa9nOzbQwDQzIpW/rbkIomrT2JllR4WRkkQYo2dKALvSw/YR5NKB9
	5QS2P+hyzGQnQlBrL2nUidf6aI2qBd3NTY/A3HIV8lpCrZqfsJBnW/0AoX06ggPuOhNzIw/55ia
	DrQR3a715OegOaT4j2Y7jtSb8YOJNSlB4o+2Jlf+bx8efPE6D3B0EeEccdNsRUYtuxCiR8Njlrd
	lNz7LMCetXEdYWeW/U6QzNxvvbeq3I6jU4KCeZ+Az8kEARY1do6gCRjMURGhqSNURBfrkfXkP0v
	j3hrPg5fnKyuKezDf8n9rDrkbzd40G5FBUbU1dXPTV454it3TLpMtU64Mo8oY61LSeTkPoKq/AA
	DoAKKjEOHkwa0go4dyTzIRGxsIOF9K2JsAP4=
X-Received: by 2002:a05:6512:61a1:b0:5bf:b74b:3fb8 with SMTP id
 2adb3069b0e04-5c3b4bea611mr509582e87.22.1796806853500; Wed, 09 Dec 2026
 01:00:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Kestrel True <gperrintrue@gmail.com>
Date: Wed, 9 Dec 2026 01:00:41 -0800
X-Gm-Features: Aa3M54qVJ6MiL6Ns8I_jfYFd28wOexZNPi9YeqU2J4fnmh6p8Z--SiVuTpjnzr4
Message-ID: <CA+EOWWcZSZt-qFcV2XX+Q4UoKADwEToSRu=in+06Gx+vdH7iRg@mail.gmail.com>
Subject: mt7925e: TX rate collapse and auth timeouts on 7.3.6, clean on 7.2.15
To: linux-wireless@vger.kernel.org
Cc: linux-mediatek@lists.infradead.org, lorenzo@kernel.org, 
	"sean.wang@mediatek.com" <sean.wang@mediatek.com>, 
	"shayne.chen@mediatek.com" <shayne.chen@mediatek.com>, "nbd@nbd.name" <nbd@nbd.name>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_090057_885436_CB065455 
X-CRM114-Status: UNSURE (   9.68  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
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

Hi,

I have an MT7925 (PCI 14c3:0717) that fails on a 7.3.6 kernel and works on
7.2.15 with the same userspace and the same AP. RX is fine in both cases. The
failure is in the client transmit path.

Bugzilla report: https://bugzilla.kernel.org/show_bug.cgi?id=222403

Symptoms on 7.3.6, 2.4 GHz ch6 at -52 dBm:

  tx bitrate: 8.6 Mbit/s HE-MCS0 HE-NSS1 (drops from MCS4 51.6)
  rx bitrate: 137.6 Mbit/s
  tx retries / tx packets: 53681 / 33633 cumulative (160%)
  during a 25 MB download: 14835 retries on 5757 packets (258%)
  gateway ping: 5% loss, min 7 ms, avg 968 ms, max 2747 ms
  kernel log: "authentication ... timed out" then "deauthenticating ...
  Reason: 3=DEAUTH_LEAVING" every 10-15 s

Combinations I tested:

  7.3.6 + fw 20261016 (patch 20261016232915, WM 20261016233029)
      the failure above
  7.3.6 + fw 20260813 (patch 20260813113015, WM 20260813113118)
      worse: TX MCS0 8.6, RX 17.2, retry delta 60%, 25 MB download times
      out, ping 357 ms avg / 1382 ms max with 10% loss, 5 auth timeouts
  7.2.15 + fw 20260813
      clean: 5 GHz ch40 at -67 dBm, TX HE-MCS2-4 103-137 Mbit/s, RX 206-310,
      retry delta 6%, 50/50 pings 0% loss with 5 ms avg, no timeouts

Other things I ruled out: the 2.4 GHz band fails the same way at -55 dBm; a
phone on the same SSID is fine; power save is off in iw and NetworkManager; no
Bluetooth device was connected during the runs; disable_aspm=1 makes no
difference (still MCS0, 46% retries); the AP is HE, not EHT, so no MLO.

mt7925e srcversion is 63F2C6F5FB89F760599D50C on 7.3.6 and
219EFAC86DF52E6004E3B01 on 7.2.15. Both kernels are built from vanilla
tarballs with mt76 unpatched, so this is not a distro patch.

Is this a known regression in 7.3? If you can point at likely commits I can
bisect between 7.2.15 and 7.3.6 and test specific patches or firmware
revisions. I can also rerun with tracing for a specific counter.

I have full kernel logs from both boots, the config, and hardware details.
Happy to attach them or file them in bugzilla if you prefer.

Warmly,
Kestrel True (Kes)

