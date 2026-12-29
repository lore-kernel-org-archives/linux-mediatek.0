Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A59B606A335
	for <linux-mediatek@archiver.kernel.org>; Tue, 29 Dec 2026 16:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L27YkdLZ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T6/pkF1K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=n1rV7MX3hHAixngHrXhS4p6bSPc5JwXpfviLa6McZ2I=; b=L27YkdLZoS1dM8nsycYrrZIfJ5
	xjEAxYXXzAthngMNsyQq+e+ou7Q8XUftXpb0tEVPuuvSML1kONMt0i0qMDhboXCh2NOOrvBBPsGOC
	yVZUuwt4aG0TP5o89QMlf/cCYIksFPE9brO8CeYf7GaaLORakoshGTe7YBovtP8koO87spwsO16Fo
	Z1JQxUfCjcPKonuPhp7vERzL3FT9g9oICv8C4b/RzZiLGmLzMG6rOMxk0oYa0HaXs/ssMvaSTUGsT
	ALVV8w2c8oEVhpIUgIkfGy2OTaQCJ8Dv7ureTduQqM6Mwo73IBIeTudY7pmXOywX1H2xRD2tWoj0A
	HhWnvtnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiaU6-00000004JSL-3O8l;
	Tue, 29 Dec 2026 16:55:38 +0000
Received: from mail-oi1-x230.google.com ([2607:f8b0:4864:20::230])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiaU4-00000004JRu-2oIH
	for linux-mediatek@lists.infradead.org;
	Tue, 29 Dec 2026 16:55:37 +0000
Received: by mail-oi1-x230.google.com with SMTP id 5614622812f47-57309bd40b1so3631718b6e.3
        for <linux-mediatek@lists.infradead.org>; Tue, 29 Dec 2026 08:55:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798563335; cv=none;
        d=google.com; s=arc-20260327;
        b=ZJuDOKVg+6NPnUFvgITGTWp0J6JgRt8KEkcBxUey6crW7L5GbWoPTBlJ/XAlttfg5g
         IjEDeu5Nx9r9PBG2cLFEq+dGrlghg1nL5JQV7TeGqzQqzUB0RJY4NnSRnrvxN+EGA5PN
         giaRUyxkB0UKpWuqWLmWImp6v71+YlQlgxE1poc77CVGiZJSiZYGa9+O98I7h32cNcne
         cUl/iN1nLneSw6gIHC/HRdl3HQs3YR+Kei4jOcw6ygvWik3nWK4XEWczspAQRPaAk5p3
         vLSuTSawBBBvOu1Wir5bx1OSBdvLhAy/nkSliPOt7x/JhdsDqdRILjzm6ZZTDQn0krnk
         i7jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=n1rV7MX3hHAixngHrXhS4p6bSPc5JwXpfviLa6McZ2I=;
        fh=kQDR12DWg75y/Cm67NCm9xe+xFLLelWKofw/qtDUqkE=;
        b=LA2IMEuixpJbffaUw0AgAbaxRjdxD0ubFT7eLY3q2Gmp8RUDLS+Pg1JF0QDB637qHu
         LJkZ9uqW4YuYeZF138hI8evJxl9mWICWkuFjb0+0o3MtMS82JFMkkLpelyQiCktCHMWM
         QB8TNg6PP9qqCEvagvDTrq4CruRA7ztvly3YQyOWVvk7zeotdop05xE15izgQRhIyRpn
         aJPj0i2q04VtV/Ykn+QydPw/UnGHdf13VLQYqglChrxOErMh6DtjZj2cBkv+bFXJOkn/
         6ew3yyyP4UQDLIl83qkYvRwWzrqPMIzQ2VmwTxs+ikR4ujwssvRpjXFlUsItkTai0MmX
         dHIg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563335; x=1799168135; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n1rV7MX3hHAixngHrXhS4p6bSPc5JwXpfviLa6McZ2I=;
        b=T6/pkF1K4nRChk7XihUA1+etFAh4h9b2s1t14daqVBMskYvJ3Iz+xmkvGUpK7OMjyr
         8kw0nk27/r039Aq7/m8WPlj/UaQpY9KuZUaKU4o9woP7CeE/WI38nKtdriAF/nidJuaQ
         skrf+mA3GqiGJykYRKZaG6Y6TevOSsjsxv6hNgxj9pctoefgiY0XwLxaq53i3WvaJSwy
         dl6gqZ8399RgpBOjVWMa6Ebqxluiq5qX9RpTyuf2sACHD62uAdrjoDqLPN4HgNdYcZi2
         HblK/Iazx59RVoF/TU0tT4Sj6K1341BgUtqAWNtX3Upvy4S4qKeasqpw8/KKdjbMhMSJ
         D4LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563335; x=1799168135;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=n1rV7MX3hHAixngHrXhS4p6bSPc5JwXpfviLa6McZ2I=;
        b=maejxYHMtQW2LPjsDGN6RU2NiQprje6sWYXr+1aE25g82k36BYLUe/hNe+7utiE/Q4
         VQ7N0LP3etfB5TM4pxBMfWZv9iZrY1zygej76lNrXlaJzcCT9LoMD3KqOGiiTwcrHEux
         RPHNznOCBcQEUqDitBfIzkhTHdG12Uq/+CxIT60yVsLZEe+HFDNnlk+j+mkf+XZ3PPBw
         OD66mNldvnbjwC/3hGlMTWsdygAhB/V+WzSJm3XRy5P0fOVaMcPXTyR/7xOZAtUc5CGO
         jI9QPSywKN6J9o50JPmUSwAwotz08sBexvk/WzialW3vWJLKqhqemdnXujX7Zi1+g8G9
         NREQ==
X-Gm-Message-State: AB4q+uG1+qW/WnY1LP+aW2WF3FKHaIFJXCrD83FTgfXdYHke0EMvJYwZ
	9nGabop6Sl6oCMjMk4DK2Xy+uBgwV0ZdWBx2zWFXol+Cx3KdO6whLLuTxFpt7UV+Rt0r4aygphw
	AXkYqPxPw68x89F2kx0pLPXghBd/udgi/Jpkm10fEDQ==
X-Gm-Gg: AZFdTZfuCyOZviDe6wSuGFQi7l309tu3q0vKkpow5FM0MOGwgsZ85eJwjYPQkAha+d4
	zxzM2yReENNjJ44341M2r37CKA9fyT5CSg/Hhf3/MbQfZ9bHgUZITBxmIC4DhCWY2yjVtSwrFt5
	qFhj5rOAagKsEg+xJ3GY1XKTWq+/aXoCRXb2THalZpYf7DCw1urMBzgHCDai0/FTbmGN1J+vR1X
	EWQt2VsMLuyNsg2amkb2m79aLfH43Z97Vf69adnWYZBbbFclYJYFzIal8tfzz5pnCw+vgdwL1uZ
	lrUjoD6OAmWUQviFI60kNGg/FtK1p5jq7EjJexldlIkmDxqBd3I260pGJYH/ICJDMBJ0HVOcVmk
	bSWxVdPkPj26IIBZoHYEghjZlBS6JhCBkeoPPGX8ojWl6dheoc7vBZZGtw4eZNq7OiKflgHBRIA
	hEQYPEcg9e3DWk+KbZjtJ21/n86p660iOlxFUmKECnDPic
X-Received: by 2002:a05:6808:c110:b0:580:370b:8e43 with SMTP id
 5614622812f47-5899c4c028bmr19421569b6e.17.1798563335577; Tue, 29 Dec 2026
 08:55:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: =?UTF-8?Q?Pawe=C5=82_Pietrucha?= <pietruchpawel@gmail.com>
Date: Tue, 29 Dec 2026 17:55:24 +0100
X-Gm-Features: Aa3M54oHmpz7rZSjl5fkFknXoAy6h3_CNxnJLjUpoHFS2qGRF2tJ7nc5v4bSms4
Message-ID: <CAE+BYUjByVt8rZSc+HeTxPbskne9jB8Z_3G7zqSLXz44Z5zPHQ@mail.gmail.com>
Subject: Bluetooth: MT7925: ACL link restricted to DM1 after incoming
 connection, A2DP stutters
To: linux-bluetooth@vger.kernel.org
Cc: linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_085536_713957_721F1E42 
X-CRM114-Status: UNSURE (   5.96  )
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On an MT7925, A2DP audio to a "Soundcore 3" speaker stutters when the
speaker initiates the connection. If the laptop initiates it, audio is
fine.

In the failing case the controller restricts the link to DM1, without
any Change Connection Packet Type command from the host:

Incoming connection (stutters, 79 kb/s):
  > Max Slots Change: 5
  > Connection Packet Type Changed: 0x330e  (DM1 only)

Outgoing connection (clean, 364 kb/s):
  > Max Slots Change: 5
  > Connection Packet Type Changed: 0xee1c  (DM1-DH5, 2 Mb/s EDR)

In both cases this follows the SCO link disconnect, about 4 seconds
after the ACL connection. The laptop is Central in both.

This fixes the audio on the existing link:
  hcitool cpt <bdaddr> DM1,DH1,3-DH1,DM3,DH3,3-DH3,DM5,DH5,3-DH5

Controller: MT7925, USB 0e8d:0717, firmware build 20261016233221
Laptop:     Framework Laptop 13 (AMD)
Kernel:     7.3.11-300.fc45.x86_64
BlueZ:      5.88, PipeWire 1.6.12

Does this look like a firmware bug?

Note: AI helps me find the solution.

Thanks,
Pawel

