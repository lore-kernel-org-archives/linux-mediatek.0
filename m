Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA3E606A325
	for <linux-mediatek@archiver.kernel.org>; Sun, 29 Nov 2026 01:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2R0sMy+K;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zP2J9bI+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ehUYFSFTqcBikrwNKIDWwIj/OZSYnFNQEVEEVgWbqjg=; b=2R0sMy+KbdCYFH
	G5Bu1lZ3snxjTwt06BtZi62qNbkvAkp7NKHby1GQXMLDM+McOgXaqQ4WSqHIm4gYkTdIuWpYyoSIm
	IN9Q16asl9B5dU1/fiJrVYR6PyQQ65afcE+8AAfr2BkSH+MBWFQOCIaL3dH4PWNjR+py8TNGq1XHE
	4x0dv9idvbtKGV+KXdJDv0FMbX132sF0LToaVrQ2T2WuhXSDynE+jYisKj5R6cJRvyFCSKuAwt/tg
	1APJm8MXJ1R/zkrGEabPAV3R1JdGNRgChZVbvDRfvRyAZOG8PZrMixgv14lFPYG5jWh/sa6ZzRcZi
	QiEStCn58K/iHc1bGGjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1N-00000001Q2V-3vsR;
	Sun, 29 Nov 2026 01:48:05 +0000
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1H-00000001Pty-1oYF
	for linux-mediatek@lists.infradead.org;
	Sun, 29 Nov 2026 01:48:00 +0000
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-3863db981d4so13184572eec.0
        for <linux-mediatek@lists.infradead.org>; Sat, 28 Nov 2026 17:47:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916878; x=1796521678; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ehUYFSFTqcBikrwNKIDWwIj/OZSYnFNQEVEEVgWbqjg=;
        b=zP2J9bI+a/RWO+PTObWs+wfTOyBubE8VnKPxdhUc5BfZqT+6dn0g1HAudNxkl7q2i8
         oQiPuIcaSUY7DohDimcbiNtMV2diIfL6WhSz7lIU76Iun3B/EN5KLncwzyl0mzyJxRzt
         hvxaErBsCSJl6JV9zs/HgFPPQQuLjgh7yaOgY/NCdAnXei4JM24QdKRSMege9TpL4tow
         4DikpnjxefaJW50CS/5PMGuqyDxncznSzwg9EJS30tcBvAm6vq9kOhl+cd3xeWFXLK19
         0DT3uIAw+cq/N4I6+NYlDFvTCB6XL/NQ8/etgiaGRakieWqUoD8ajv9+DKZe6EUzj36y
         Rhgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916878; x=1796521678;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ehUYFSFTqcBikrwNKIDWwIj/OZSYnFNQEVEEVgWbqjg=;
        b=arCcXh8lpS4T2LpC/trT3Qk44wn6iVukmrzXrTAC9pQlbQ0kdgriCuknJj+7ugKE5c
         jifk+C8Z3ZtRc/LfwyFsY4W517hnjAeoGYhqqqGmVYCjFUkhjcvvwWeMf500IMMwyptw
         fnOTBDH4Hws6x20rzF6KTbHPDhJswezNrNlCqKMoyTJurzHcl6rxIiS3xEng3vaBNx2G
         jiUx7BSqGLVvTLxv9OPuJALDmLcH55RssVZZxYysos5DEwFuTu2GEGjFtOd3TOqS5aWM
         CwGV7gBpRXKkfc3l+BtFW1PLCwfFh9CEza0I36Qof8Mn+lZ29KzNtxudID7tjChNAQVT
         GWGA==
X-Forwarded-Encrypted: i=1; AL+hErFYhja5ahv/2NNA8wvkxbLaJiPgG1FMrsNZhg1EwCQ+RCvfRiTpsg/CZd5dXDlphbr7HFpdk508KwQBxhKtFA==@lists.infradead.org
X-Gm-Message-State: APuU4Z+3k01gW+IQROgcHiG7Lv/e8kaPtxM1Xoi41ej8NhurjPz+51VB
	P7tgSR37WiiOt+lafLcnr6F2q3e5vJMv1OKg75r09BHeOCnodwYKhVIN
X-Gm-Gg: AZFdTZdK6kuhHUSJPlKOGD/gSxL77TyzMCMgKb+Pa2wu4QiWTnIUjUc6ctx7b3SnJh7
	4JerLHxmSlmYEBWcbM/vp/8h0fLcp4W53pB4rUvHWJQ03+J7NSm4OowLg8k1wYG5oG1ziatlU1y
	q/sha8NJOQs8KwCrlqybEAtcdgRHQboGKrYehaSrSVTOssdIlM/eKI6xfiFAGJQbfyawPYApv3+
	gi2JLMk1Bc36lyO4ibpFLhisfPyWQ4Imu6Z9MzB6win3uxFUZnZhha6V06wJENu+7wLe6gEcpuu
	uVo15qgyesVMHXAy432MANIbopffr0Uix+OhqtQdkDaOxkNNmyLXKrcuufwP3Botw+WYjY0e7+n
	MDLp8z6fJ2s0esj1PrboQ0HE92t1RG4WNzFyydJ4I2OJIyccfunEmBzFT/d4HO/z5GhWVhnJmPO
	IIIVNYRCbI6gX2i3s9KOSHEHPL61TjECV117psZ41b47g6OlWRlgFNWhXQEB+tsoT93+VWno6RH
	APoi4fUeGPwTum1lqAPFoMbLa2nVmf1F3x73m/ZeXgsxR7FbDGYl8Owe6cdkyLZoYt/YxWjXhPY
	q897kwwaW3FGltGNJUHqWltn7m1Km5lZFR6wVYVuSA==
X-Received: by 2002:a05:693c:8084:b0:36f:4981:da16 with SMTP id 5a478bee46e88-3857073f5ebmr26975009eec.25.1795916878537;
        Sat, 28 Nov 2026 17:47:58 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:47:58 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH linux-next 07/33] clk: mediatek: mt8167: Keep muxes descriptors alive
Date: Sun, 29 Nov 2026 10:47:19 +0900
Message-ID: <20261129014745.3375923-8-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174759_479815_CB79EB4F 
X-CRM114-Status: GOOD (  11.40  )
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

The MT8167 topckgen clock provider uses the common probe/remove
helpers. Its remove path calls mtk_clk_unregister_composites(),
which walks the original descriptor array to unregister the muxes.

Drop the __initdata annotation from top_muxes[] so the descriptors
remain available until the clock provider is removed.

Fixes: beb47f194207 ("clk: mediatek: mt8167: Convert to mtk_clk_simple_{probe,remove}()")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt8167.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mt8167.c b/drivers/clk/mediatek/clk-mt8167.c
index c88c41aa7fdf..d05523294251 100644
--- a/drivers/clk/mediatek/clk-mt8167.c
+++ b/drivers/clk/mediatek/clk-mt8167.c
@@ -519,7 +519,7 @@ static const char * const nfiecc_parents[] = {
 	"csw_nfiecc_sel"
 };
 
-static struct mtk_composite top_muxes[] __initdata = {
+static struct mtk_composite top_muxes[] = {
 	/* CLK_MUX_SEL0 */
 	MUX(CLK_TOP_UART0_SEL, "uart0_sel", uart0_parents,
 		0x000, 0, 1),
-- 
2.56.0


