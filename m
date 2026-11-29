Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCFAF606A31C
	for <linux-mediatek@archiver.kernel.org>; Sun, 29 Nov 2026 01:49:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fn1lTN+e;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tKcHvI7H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XEkloJ/jCwht+p5WvMyHZq5Xs//Og4faq1QsYPZk/f8=; b=Fn1lTN+epUgCLO
	xskGx64ceyDikCVnkrZQ9tLCGrixFXHLPLTYc2LxXeq9tfG7NLoA4sPGwS0BeitJ8NOjE3mhBiP2v
	RYDLqIBzM/VumEFdpSfrSMPr8zr+me7VFonNDHAr6K5d+o3LppDHohmmvJOBuLTE5GQR/snaqYLdx
	njn2pHgOJ4PdjyNEANfWrW93VzKwfq7sDYs+cCNfzHHZEtdZVTrzJaNtRdy8tG7dvcyg9Wi4SMIWB
	FNpQ6/T8lJ/NLUDY/4+8SIfCfTr1QA7GRki570l5K+PsiuaYLyd4HG07ew5UpNSt33o48vxJDmomo
	eDtFbX1cL7buqXAZ2u4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU2e-00000001RQD-2OH1;
	Sun, 29 Nov 2026 01:49:24 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1a-00000001QKm-2ulu
	for linux-mediatek@lists.infradead.org;
	Sun, 29 Nov 2026 01:48:22 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-38644aedba1so15130498eec.0
        for <linux-mediatek@lists.infradead.org>; Sat, 28 Nov 2026 17:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916898; x=1796521698; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XEkloJ/jCwht+p5WvMyHZq5Xs//Og4faq1QsYPZk/f8=;
        b=tKcHvI7HwT9V6vtBoNjbMKb2++IElTt/M5CD0H6+Agcxu74Nz9NXFNNMPQ4D8D+gHs
         JCW1xd9O1RGio2lEcqyhPfL75OHMxeOmoznYP9uh9z3BEEcBmhoqUG/tGN2rDleHQuQ3
         hGa6Qdx6/vO0sz5cR3Q2DIF66LgeWmdKm15kUPHlvpEUGMz2iM2cMERCE7156x4ShYmK
         eOgYNbKkYoG1jlqJE1ga2p8cFI1JGZtMAIPiaccaDk8OobkycUtc8xxoXKN0+3MWIE5r
         n8HShDXPYNuL+n8HszzQc+wbYFlD9FNNUaYgeXDQ9ABAlRzPJgs6Ejq9Gmx6uQ4E6OdK
         0UeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916898; x=1796521698;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XEkloJ/jCwht+p5WvMyHZq5Xs//Og4faq1QsYPZk/f8=;
        b=vvISCQI3RJ+9LLYEhddBNWSVrDlELC2XRJZsW3Jee/eXYcjwxlqlTuBj6dbCKt543c
         g8++rjDSDRCcvQqSE4Ggdcoe7vdArYNCtu/EzAfBQFUi358Nei7yI87ODvUbxM9BemCR
         UakDpNhnrj1yUCTuDswucTSa2U2U3pEqJVlOUIU0udmWdkzfIYI8QCKOADD5w2aHHzKT
         2Xehna+o6yvujH0K7dTmgjfW3SEfeRDgQDgdcn4d/ix5oebBaiQg5g7YLMN6bKPF3fwL
         /CFnOqizwcVbCQSnbXKi0cxGNNwdFcpZUi07eV/zVhblyshFPEFPy2RdoVErFbBwNrgr
         BPDQ==
X-Forwarded-Encrypted: i=1; AL+hErGYNDNl51Vb4L3NKESEqNNrgB8EvYo5KJedPncGfZ14STkf435H5beL/9lEagumARKb4xazOwpPT5JOAHRoFg==@lists.infradead.org
X-Gm-Message-State: APuU4Z92RXiza4HeKzQlajciB4mRv2cnGtRfcz+V90ebcFBlTY/tR7XZ
	dsq9asT1Eokj/vDxGBQGFtswWynE8c1QouNB3vrynHFgg7lrCDdSj5iP
X-Gm-Gg: AZFdTZcaGBiFaTOONPYGjvTQ5uwo1NojdKt7j9QxIb2MwQYhe6xCkR4krwNizB+p54W
	BYQmJDIh93kAe1Uk7FLxo3/opmoUKOK1Z1WzUsMy8V+x94aYx1U4MA/VzDnwt1ppVzWV2+dldKZ
	XEA+NFJNOHEe7lg6/lpun0kFlnY5qysnZPyAXnpVOCRLi+JWpO3KM5ERNd2/iKohtj3hCyR9cx5
	Q3xPioljDNASvpGvj1du3vKSmlQuqXJjUUDurrCj/PTUjizcfn3WsObH36/fPoj/kcMzYwlcHAT
	KIPXuvs99O/z7L/Cir2ig7QK70MnZsmqsAo+vgQZvwBbfsN1Txbsbtf/1t8NE4CJPfaoCtwjO9r
	GuXQYyBZwO/QFCFORGvV5K4Gfi10AUwEXdkLfrysWRy7TBdecXTLaAE9Tw7y1WkRiu6h/+wBWPL
	gHogdd4oW25j2Nkaw9ZxRtpNnW8zvDpiPWVGURQY6Pq3y2PrldRvBR2eHcsenkjQcZapBcfgrRA
	0aBRcpP7I/PZ8hP919UmVn6mNt6mbfs47OSg7Zh5aQvkw6bTBrgdcrI3R6Hpup7v9l+PUrJezeG
	npQQ7Xhw1zf4J5Mk4AhNNeqxVGS9As+LzFG6OK5d3w==
X-Received: by 2002:a05:7300:c01b:10b0:386:c3c2:a37b with SMTP id 5a478bee46e88-386c3c2a444mr17417248eec.4.1795916898006;
        Sat, 28 Nov 2026 17:48:18 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:17 -0800 (PST)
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
Subject: [PATCH linux-next 14/33] clk: mediatek: Fix MT8173 onecell IDs after common probe migration
Date: Sun, 29 Nov 2026 10:47:26 +0900
Message-ID: <20261129014745.3375923-15-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174818_764740_4AF3008D 
X-CRM114-Status: UNSURE (   8.96  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Migrating the MT8173 infracfg clock driver to the common probe/remove
helpers stopped using CLK_*_NR for onecell data allocation, causing
a out-of-bounds registration due to an missing dummy slot for ID 0.

Add the missing dummy slot so all clock IDs stay within bounds.

Fixes: 8c9dacbf42f1 ("clk: mediatek: mt8173-infracfg: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt8173-infracfg.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/mediatek/clk-mt8173-infracfg.c b/drivers/clk/mediatek/clk-mt8173-infracfg.c
index fdd994736e83..2feba32da252 100644
--- a/drivers/clk/mediatek/clk-mt8173-infracfg.c
+++ b/drivers/clk/mediatek/clk-mt8173-infracfg.c
@@ -47,6 +47,7 @@ static const struct mtk_fixed_factor infra_divs[] = {
 };
 
 static const struct mtk_gate infra_gates[] = {
+	GATE_DUMMY(CLK_DUMMY, "infra_dummy"),
 	GATE_ICG(CLK_INFRA_DBGCLK, "infra_dbgclk", "axi_sel", 0),
 	GATE_ICG(CLK_INFRA_SMI, "infra_smi", "mm_sel", 1),
 	GATE_ICG(CLK_INFRA_AUDIO, "infra_audio", "aud_intbus_sel", 5),
-- 
2.56.0


