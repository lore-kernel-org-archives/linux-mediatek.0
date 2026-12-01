Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD75C60A261C
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 16:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FcXCMw/u;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=hdeywRAr;
	dkim=pass (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QaK4W7m3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=us+uNRDL5wCdOcy9/6FCTZLX9sQIF8tvWGlp7dkMHtI=; b=FcXCMw/uuD85/j
	KpJ4Y+5FqRyblLezpsnkpms2BMI4v6EB3tXmn03vsnsGBEonyf0jhW7uvm4Xh11o/Jf3jeeMawf78
	asLv/3376xrMKuGhV/mbKBCHr5Coxjbr97OIXLoBIJsvlSdfCmMy74koYcSuaQo97xKXZmKKlWtVv
	/6OyWsa7vRieOoce6z41lz40C4MGSM9L7tRG0lyXXK+Y3UneYF1JqkuH6DP6ssCeyokPOktHszJk8
	YO+DdKSgwdRM5lEvk8tHortO9wl/UHWX5EMDNeWV7PlC4x6OeCtSK2PbTdlapM7R1wFlpmRdBBUht
	FJE9RUUmQdUDg9Xn7k+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQZu-00000008gvn-3HJW;
	Tue, 01 Dec 2026 16:19:38 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQZj-00000008gbt-2XaN
	for linux-mediatek@bombadil.infradead.org;
	Tue, 01 Dec 2026 16:19:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Cc:To:In-Reply-To:References:Message-Id
	:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=us+uNRDL5wCdOcy9/6FCTZLX9sQIF8tvWGlp7dkMHtI=; b=hdeywRArZut9db0e+Lqpawxd4W
	POOhWI2xWQiC4LZhlUBdOfqoTuCHfzP89/cvnR8oqCE879i0U2omkKNS5GZnLCa+EBkavYLyU2Ahz
	y9ifs0zj7VoVycpyM6dM9991QwHr8jPC2xeqyzHm3NkYFDKwQpbNcZlWOdBI+TbP/iJp+618yQa64
	mFvFfUEJb2GOo6tUh52/raUN3r+Zdn+KQFGcbkvlKgvRU4Uexwhi7Ig8EcZXYcAcxLfieK+IccPxd
	YsQDy2MDoOhaqG9g4X78LJi2dCqz3XmtNcNxBxk4WqY6gRuMBKWBLXTSCxptsVDe84daTCdgfH6eL
	+zvKC77Q==;
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQZf-00000008yfs-2i2f
	for linux-mediatek@lists.infradead.org;
	Tue, 01 Dec 2026 16:19:26 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4b467581b98so112088955e9.0
        for <linux-mediatek@lists.infradead.org>; Tue, 01 Dec 2026 08:19:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796141961; x=1796746761; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=us+uNRDL5wCdOcy9/6FCTZLX9sQIF8tvWGlp7dkMHtI=;
        b=QaK4W7m3W2diWQe5nPCAiRfd+j9KV+GZb0O2DD0w59B5tEA3n99RLeMAiaGurAphai
         VdYbWKyfi++rPkX2q38dfekPSun0q/kmEUZFI4zI4hGLDKLSIHmBkdMoJykgIHiCUrJ5
         f2+CQ7NPe57lpwmYymezIkC50o4AiOj3dReOon7gACnG1j89UVGN2UhAfBBB3iEyEuRj
         i5uiWhZGt5sCkjntNoTM94niDpDDlGi4NriTWJ/1MUks4sDDJoIlbR+ObkKLvSyczFTm
         8FxdQgA2EefnGslpLS8g1sKqNIvlFKdIsjRtL3ethi0aujDelAjLz5Vo1ISxaPzt7kx4
         RL7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141961; x=1796746761;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=us+uNRDL5wCdOcy9/6FCTZLX9sQIF8tvWGlp7dkMHtI=;
        b=hMpwV/CN46atVMLjDu0B5XUVJJc1llTJ0CikUnLd7nI0jlH7g9IW57c3QUu8cNNWrj
         dRgL3oHAf/C9QBSRHJtJvlkqB1F+vARq3EAJYOO3r9OMjCcsXNC5AkbHnTp/vof/47Zm
         yxR8QOZy2OJoE0cC81A1d2oWuFDBSSq49+nlfujBsnOyh93uhfxNc1u1TnRudAPfmjI2
         YHK3EsvmKC7L/8FK/oEEym6LgL0BR3Yt9V7wWQiEzaZU+b4pICv5VrCf3EQ0TaWtpT/k
         wX1kTu8bpkQp/TKM1E9jgXH2RhZ0C2rlJAh6MNnR4NbvwkIt3vn+Xo6a5tZ5PsU8DH2U
         0htQ==
X-Forwarded-Encrypted: i=1; AL+hErHrTVvF6J/sFrD2TYef3NghuWMYgtE4hLgFLWyUcd6TMEyRKSebavjmmIZGqEyxshx54oeMIcmt1QUew2y5FQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/pnHFTNCMzzmLTStI1O4nKafuo6zQ1fachZ+GO/+C7hiDV81+O
	yZeCE4uujrsrHREVGpN33GvIDSrLoZ1tuCE3j7q+Wuzi1eRcVwzVIG6TUhxZp7Tan9E=
X-Gm-Gg: AZFdTZcrSiCrt4s7lp6tKwlvEo7VPyTp4He+Ee1AX1h5AIStKdF1OIdb6qKyb1McGw7
	unfIpTMhmCv6kqdJA2F1CB8UESwrq8hS+LPXT7xjXeWgG+e+rt14ABdvYhYRUxV/XZLSDIt1Wo4
	dTeppbGrgM5z/2MAdaRl+uQDVE8dz/yYccNtiJ4uh4pzlhf0xRRv7nZHXG4KQ+XAwYhLm8nghwG
	DWOS0/hshMl+UFABZCpW0+KlhV7SQZn196sIa+atwrUGVbBQZwT7PTM48Nd3VPfSy4L4lzSAlM8
	McRfGcQOrk2DXfYe9Yuz42OEVyT/QOia2M7rWianSgKw5yfjV6r9z+CYMDYmagw0RqV1kxmP04C
	CIsfIBnNgtcUzaa4PM26rBj7voGXFTmICiDcXX5QzKjX/kOiNEjq0QXgWokgQbVQmu5qLSfuWny
	v+Ww2q7PpWYpHoxOpIgIbwIKcdDbrssaBEQzADf9xcEGAEu/1O7lc2HDS+w4oGNMqpCUX40ZkWJ
	k0Gs81dLppV0jV1X/H5js6pZqUy+BoTxZSRDTjeMriGw/gF8r0+s6TATmrpVJ1DQXPzDJ2ksFqE
	SCFSLm6+o7V6VlL9XWRtWU82KSUgCHgDYvlTkRWuS7QikoB40vgqYkQKSEQdupcaIzPGfKW6es9
	1XbkH
X-Received: by 2002:a05:600c:a55:b0:4a1:992f:d0e7 with SMTP id 5b1f17b1804b1-4bb889234a7mr717195955e9.16.1796141961157;
        Tue, 01 Dec 2026 08:19:21 -0800 (PST)
Received: from [10.42.0.1] ([2a00:23c7:1d1a:9c01:30e5:6d0:8d5d:1fe7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm945231845e9.9.2026.12.01.08.19.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:20 -0800 (PST)
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Tue, 01 Dec 2026 16:18:53 +0000
Subject: [PATCH v2 07/10] mtd: hyperbus: Unify list terminator for
 *_device_id lists
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-acpi-mtd-v2-7-e3323514e85b@thegoodpenguin.co.uk>
References: <20261201-acpi-mtd-v2-0-e3323514e85b@thegoodpenguin.co.uk>
In-Reply-To: <20261201-acpi-mtd-v2-0-e3323514e85b@thegoodpenguin.co.uk>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>, 
 Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 Vladimir Zapolskiy <vz@mleia.com>, Robert Jarzmik <robert.jarzmik@free.fr>, 
 Alexander Usyskin <alexander.usyskin@intel.com>, 
 Joern Engel <joern@lazybastard.org>, 
 Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Michal Simek <michal.simek@amd.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Brian Norris <computersforpeace@gmail.com>, 
 Kamal Dasu <kamal.dasu@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 William Zhang <william.zhang@broadcom.com>, 
 Anand Gore <anand.gore@broadcom.com>, 
 Kursad Oney <kursad.oney@broadcom.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>, 
 Han Xu <han.xu@nxp.com>, Paul Cercueil <paul@crapouillou.net>, 
 Harvey Hunt <harveyhuntnexus@gmail.com>, 
 Keguang Zhang <keguang.zhang@gmail.com>, 
 Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
 Liang Yang <liang.yang@amlogic.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Stefan Agner <stefan@agner.ch>, 
 Lucas Stach <dev@lynxeye.de>, Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Jacky Huang <ychuang3@nuvoton.com>, 
 Shan-Chun Hung <schung@nuvoton.com>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Linus Walleij <linusw@kernel.org>, 
 Kyungmin Park <kyungmin.park@samsung.com>
Cc: linux-mtd@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linuxppc-dev@lists.ozlabs.org, imx@lists.linux.dev, 
 linux-mips@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-msm@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-stm32@st-md-mailman.stormreply.com, linux-sunxi@lists.linux.dev, 
 linux-tegra@vger.kernel.org, 
 Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796141937; l=1460;
 i=pzalewski@thegoodpenguin.co.uk; s=20260430; h=from:subject:message-id;
 bh=m4A052apEymxSis13clmDn7Jj1hGXrqMi4JHQouIyd8=;
 b=8tUlL5Al2zzbY57ip2S6ezF8mA+cPqYjRqIGlLS6JHpoaQsr5nvToaJMZMzMFEkguDU2FjN5x
 8V64vsqrRUQDZlvaznGfrfQK97Jfu7SeEi9IQIs27TgGB3t/T513NEs
X-Developer-Key: i=pzalewski@thegoodpenguin.co.uk; a=ed25519;
 pk=vHq4n9IonORH2GTzLv8r6CWAFHzgfBuNkQPXA8NSly0=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_161923_710622_683E4F7C 
X-CRM114-Status: GOOD (  15.11  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Unify the list terminator to have a single space between the brackets and
no trailing comma. This change doesn't introduce any diffs between
pre/post to the compiled binaries of the modified drivers and just aligns
these to the common style with other *_device_id arrays.

Signed-off-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Acked-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/mtd/hyperbus/hbmc-am654.c | 2 +-
 drivers/mtd/hyperbus/rpc-if.c     | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/hyperbus/hbmc-am654.c b/drivers/mtd/hyperbus/hbmc-am654.c
index acbcc3b55d86..bac24d9ca02b 100644
--- a/drivers/mtd/hyperbus/hbmc-am654.c
+++ b/drivers/mtd/hyperbus/hbmc-am654.c
@@ -255,7 +255,7 @@ static const struct of_device_id am654_hbmc_dt_ids[] = {
 	{
 		.compatible = "ti,am654-hbmc",
 	},
-	{ /* end of table */ }
+	{ }
 };
 
 MODULE_DEVICE_TABLE(of, am654_hbmc_dt_ids);
diff --git a/drivers/mtd/hyperbus/rpc-if.c b/drivers/mtd/hyperbus/rpc-if.c
index 9eacc9ec7382..a0917f407d7a 100644
--- a/drivers/mtd/hyperbus/rpc-if.c
+++ b/drivers/mtd/hyperbus/rpc-if.c
@@ -165,7 +165,7 @@ static void rpcif_hb_remove(struct platform_device *pdev)
 
 static const struct platform_device_id rpc_if_hyperflash_id_table[] = {
 	{ .name = "rpc-if-hyperflash" },
-	{ /* sentinel */ }
+	{ }
 };
 MODULE_DEVICE_TABLE(platform, rpc_if_hyperflash_id_table);
 

-- 
2.53.0


