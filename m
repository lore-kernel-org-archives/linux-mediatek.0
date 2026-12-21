Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 030DD606A337
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 08:10:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OveckiZx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BkACftB1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CurxDGiWdGlL0Scl8tWuz5m/X8Hzq3mvraDwiJ45Qqc=; b=OveckiZx6xgMg2tq2XXrsk2Xo3
	/SG6gF1M5D6GyaC4DahOKtDgNYNEcbHSBTmYlwOWqeD3rSpLX3qZVqJwbQbSDfy0F/NkQCz8ywyWZ
	egp1veEnX2ZifFGarSG6m4L5TDaQA1ZCbp6/bRAMtI3n0fTvZYHNfFR7zoDQ8Gec9AdCOzkR/MyMD
	soj9e4OeGGLDnPioSskgI2f1SCnxVHPlHQYdWCxJrG0fsPVlTCN3drdi/Fy99C65Tyrn7YIUkly5u
	VLvp/RX9TB1kvtoIf3NM7/mhVk7HBhTb0XXN8FRhcr5dmO5jdSzwhdME+RbXSx3285FTPYuWctguZ
	fzHR50hA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYTg-00000007QRi-1FDG;
	Mon, 21 Dec 2026 08:10:40 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYTe-00000007QQJ-1itJ;
	Mon, 21 Dec 2026 08:10:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E225942468;
	Mon, 21 Dec 2026 08:10:37 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797840637;
	b=IZ80Y9WL9bQusLTtSaE4AKri6TcH1Tfmer0r9GI52syMadvPlOg1WySyI7bzx1RxqUlt
	 7aarcPSgsc91GgwYdeo4PQ/nakNwyaEeDtKrrSpT1m5EyVSwNtai9xsrXWo6gVYkQYZcj
	 wHu0cQ6z2jfNRnJL39PgBcVk6XXgeuyPcM6ulwqbS2e5iQ/CrBcSyMSVJvGuwvXyxtca2
	 m7G0waY9bBPWmcc+cBOkTtzjlip8yZsuqbT4aoWzkooKcmzUiRIxphItd1Rfg7ui9vEUW
	 RTaifyrteEz9zaHHPvGzeke30ahkm3ATgGYBkTtMQR/cIa7UQhuZ9fVsYXiBp9wiRVA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797840637;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=CurxDGiWdGlL0Scl8tWuz5m/X8Hzq3mvraDwiJ45Qqc=;
	b=ZIMwluWTvPrgrL8BC7CAoVwWQNZcQBqvlC0dTKKF6GR/wk2Uh9hrQyfwJqTxobvai5G4
	 OHHArZwKKcFCchxEBXgMqhQXRaHPuL+HNOOsupeCiK9bCXOSTFGiQxXENQgXjYiwRCY0J
	 kd7yquuMitmfwG/NQwiXnMBre3Ht6fmoDBt4W9bfSQNcXSZASf7v6wP+Im1wuzXbX43VS
	 QBFNOdLUGQ/TkOPhxIXiEROBHr2axzKP1mg5Jz8OSHrW+xF+Gn6y6gPRbuwcT4uCFDEjB
	 3DRjWea4tlTYPIupeQYvt4kvwyGAlTuixp/Em2SzMIb+L1jwE8iY/tB6otSxpxkHmog==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4E4A21F000D9;
	Mon, 21 Dec 2026 08:10:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840637;
	bh=CurxDGiWdGlL0Scl8tWuz5m/X8Hzq3mvraDwiJ45Qqc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=BkACftB1L7sUCJ7mXMUUVCvTKGv60NwLUTItqwTxyEgBsDU08E5hqMikY3fNKRczP
	 qARnc7Q3sBXTr7UyrRqY5DdE6XPGL2w2UGCVCI0JBPj8vGyavBwnPXufV6QGqJ4sMw
	 g+Y6Pn5E5xcZlnZuOkiQm1yNO5gG0qGzjJW7cXPfrLrWTG3Itu1M8QV3KG870fca0E
	 h7gdtvnddJayIvkWr8hzkBz9wHI/ekrL++HfWhA20wH2TW8yJbBSQnwjBpRFARKii2
	 OOcg5QnDjSejRyTMQTVKaDLhYdX2ih51HLI9KxakDI19nW/PLjABD3nCmo2sHbYncG
	 1EP3tcUJvSIJA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D6FE35606B;
	Mon, 21 Dec 2026 08:10:36 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Subject: [PATCH 0/2] pinctrl: mediatek: common: fix MT8135 pin
 configuration
Date: Mon, 21 Dec 2026 08:10:25 +0000
Message-Id: <20261221-b4-mt8135-pinctrl-fixes-v1-0-054e384f8299@enser.io>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zWOzQ7CIBCEX6Xh7MZCf6R9FeOh4CprlDYsmpqGd
 xc0Hr/ZmdnZBGMgZDFWmwj4IqbZZ5C7Slg3+SsCnTMLVateKqnBtPCIWjYdLORtDHe40IoMh1b
 qbqj1UPeNyOkl4PeQw8fTj/lpbmhjqSsOMzGCCZO3rkgF9x7XCP9fxeSI4xzeZV9K6QOH2nsIr
 wAAAA==
X-Change-ID: 20261218-b4-mt8135-pinctrl-fixes-741859089063
To: Sean Wang <sean.wang@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Bartosz Golaszewski <brgl@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>, 
 linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797840636; l=1295;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=QBLJW87qSUoTVZXSEiGjWfYbN/6lBsNsejCxQpmkTco=;
 b=xfPBovFKMVg513E6Q1Zr8LIG0V8ntgumjgDj0yLVsKGOLa6tcQ/x7NIStu0ZoD4wkfkXwtjWY
 /zeGRHVS2xCBYgZvdH/jxPvTdM6Qej/rMYyj3A37dvIyWWRt5+ni8Px
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: emcp@enser.io
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These two patches fix pin configuration on MT8135. Patch 1 corrects the
input-enable and schmitt writes, which changed the wrong bits. Patch 2
uses the right syscon for the direction, output value and mode of pins 34
to 148. No other SoC changes behaviour.

Tested on an Amazon Fire HD 7 (2014, MT8135) running next-20261218 with
further MT8135 patches that are not posted yet. The kernel was started by
kexec from the vendor 3.10 kernel; a cold boot was not tested. Without
these patches the eMMC and the backlight controller do not work.

Akari Tsuyukusa posted a refactor of the same syscon selection in January
and later withdrew it [1]. These patches do not depend on it and only fix
the existing code.

[1] https://lore.kernel.org/r/20260111092833.466263-1-akkun11.open@gmail.com

---
---
Erik Peterson (2):
      pinctrl: mediatek: common: fix MT8135 input-enable and schmitt bits
      pinctrl: mediatek: common: use the first syscon for MT8135 GPIO and mode

 drivers/pinctrl/mediatek/pinctrl-mtk-common.c | 33 ++++++++++++++-------------
 1 file changed, 17 insertions(+), 16 deletions(-)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261218-b4-mt8135-pinctrl-fixes-741859089063

Best regards,
--  
Erik Peterson <emcp@enser.io>



