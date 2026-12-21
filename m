Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8933E606A6AD
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 13:44:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hyf74NMq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eTpnouX+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pu2WU9eLo//wkjBYvWgK7pbBBm7aSwcBhCC1BcHxMPE=; b=hyf74NMqhuJH8r
	SnjUSPi6JDl77oLCRQdL/RHKmbf2gAZvLBOrNwiPIZlztFdRv4ZQZwNSHhzGb4SAAwcHW1xXg0x00
	8OOsZMsE89XKldkCZuE6vzhDOfqzA5HYK0RpD+T5BKsOBqVpHcTS8vN4TgDvyOkSCEt+ZVVy7UhjO
	b9Q/I9+5dryjzcqH2cW0RkDiTH5Gk3wobHkDnQsgnlvBUjMSbcnb75S8Ypa9/v+4N7Wl7NTTvSxUk
	Q6WKIXaHgxw+v14lsyEi/+FdalM2YKSI28m3PgSmuW2LtyM33ymngaPYdahlCI9fLrvdIyZL6jgid
	BMcl7/taW+Mm6KLjI1ZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdgz-00000008Aez-16wx;
	Mon, 21 Dec 2026 13:44:45 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdgt-00000008AZn-1L7K
	for linux-mediatek@lists.infradead.org;
	Mon, 21 Dec 2026 13:44:40 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-38a2a394335so5474437eec.1
        for <linux-mediatek@lists.infradead.org>; Mon, 21 Dec 2026 05:44:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860679; x=1798465479; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pu2WU9eLo//wkjBYvWgK7pbBBm7aSwcBhCC1BcHxMPE=;
        b=eTpnouX+7fgsj+TuTI3twyqc1eU1Haxvc5hXBSKRKgX9RZlsqaqw42pe7IGEYlcPgU
         on/Ef06bq47zkAnqo3MHv3VgLubkwjl8LmhHPvk8WdmmvOgm/gjXbDf7XMLslXVUld/3
         Lvvu8T6GhVTB+daeKEu9jcF9sOojHCpxRxnceg2gtwIM4rNo7QqsbbEtfxingWvxgnGI
         /m8JGFl5Bh9770zlgUvVKWHwDpIzmkL+xdtnJ83E5vMyTQxFP3YhZaW5SgKjd0O9Je95
         6Rth6Y7fdM+rrRzi1csSIDtbD9jrvIEyc6wPcwlpQr1wTnKEiMWI4ju8liwPTTI0QLIL
         V6xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860679; x=1798465479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pu2WU9eLo//wkjBYvWgK7pbBBm7aSwcBhCC1BcHxMPE=;
        b=aLJLCLI48rfOqoQewAS2ku2iVKhnSBspEaUEXBu104nEKmSJzRWPe1oIzTAJUoJSE9
         dPp+C5/W/h7hJM3nTe9Ziv4LaILLDgRCwGH4bbHuifiwQA5DhXQnnHQRQsPjHHAiCtNA
         3FIMR9BGTMcpLY0i5gxlpY4MzJxU/oUg8W7R39GT8UTBgawexcl5DLSOryk/MlI63VUc
         6i8KMBoF3EoGZXcWSj7AQeqFGuRM8Yucflzh+Ji2lbmks6Z642PQgFZoj7zEYF63f+XY
         5guFq0+UbZFv7ftCFQTh7Uvzi6XuLkKnC0nMFQLZbDwIPiQQV7zxEtODtWvjSja3zI8k
         6A6w==
X-Forwarded-Encrypted: i=1; AL+hErH04VviyEbF0p2SKNBVEY+V/1/6J2xk3etqb29bYtUqh/PHDvl0eCcYSLxuMaYwS2fAg3uIzjihyWr2lpIhkg==@lists.infradead.org
X-Gm-Message-State: AB4q+uG/mKJ5CX8ID0vTAPZYJRH5TriO7pXlNWTmLHpmGqH8tYBY70qL
	lXxwS8Bnj1mg1rHciPdOWPYbOJ8QDx1ehzTDnkcJk6fbxvR8ghZRSjm1
X-Gm-Gg: AZFdTZcQsT7CPRMG6j5v/CFWDycT1sSwufqR86SSBWTqlp403njenClj1FZhEy5LWwF
	+UMO4SjwOt6YIyfuv59TK994AK4mSXRnrjqmqDx3HjYNOGO3DkkEJW+IbQaOR9Cs24Xh7CYPevO
	BybR0T+NRVsdDJ89gu+4mNKbIAh182gbNteZRSM/tGb6H0/LKf4OE4xumjw3W5lEqGqQxyJi59V
	EBQjHWX47agWLOerRWafLTn8RFWNJuOqEsQBGKdtLt3nigaSGpnE1JcBQlPxqYBcG1V2af6kxSF
	B7lSrjWGPd1PtSC0GYkll9YYF2aIWX6cboKTm0sD3baxadhAFk3oVKDCdEywbDPMg44zUj3mBWe
	dVbfryeiPM6Xq2KcgvQjgKt0hwGuvwrWQCLEhWYMQ0z03ggyBQ1lF2eOPVLju1LFK4IrP2+HtnJ
	2AoPRCz4LjYA7MV54Sv4dimCJRc2XR8rM4OSQQKMtfBtj+emsMTHfyRkj3VIqEvnRy6ndFXd3iG
	V0ci3p8rH7XHQ7FaYBoS9r6aKlcjyFH6IEMquTWWn49XETkoCbW5A1l+d83owOrw7nJnL0Xzbx7
	M3ytYbkV5XfxXAuaJlGgHMWfVOBSCxS59ia8tWD+gr1dSEQOe95bHG6qqwn/74Y=
X-Received: by 2002:a05:7300:7244:b0:386:c960:278 with SMTP id 5a478bee46e88-38a9a3621b1mr10683542eec.17.1797860678621;
        Mon, 21 Dec 2026 05:44:38 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:38 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>,
	Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Jianhui Zhao <zhaojh329@gmail.com>,
	Ryder Lee <ryder.lee@kernel.org>,
	Sam Shih <sam.shih@mediatek.com>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH v2 04/18] clk: mediatek: Document populate_children limitation with pdev probe
Date: Mon, 21 Dec 2026 22:43:48 +0900
Message-ID: <20261221134402.3672780-5-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_054439_360140_42B60815 
X-CRM114-Status: GOOD (  10.58  )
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

Commit afcec47eb847 ("clk: mediatek: Add child-device population to
probe/remove helpers") added child-device population support.
However __mtk_clk_simple_probe() passes pdev->dev.of_node rather than
node to of_platform_populate(). When probed via mtk_clk_pdev_probe(),
pdev->dev.of_node is NULL, causing of_platform_populate() to populate
the entire root devicetree.

Passing node to of_platform_populate() is not enough due to the
argument type mismatch with of_platform_depopulate(), and addressing
this cleanly belongs in a new tree-wide OF helper rather than adding
boilerplate.
Since no pdev-probed MediaTek clock drivers use populate_children
anyway, simply document that it is for OF probe only.

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mtk.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mtk.h b/drivers/clk/mediatek/clk-mtk.h
index 1628f073eb29..8b3d01bbf8e7 100644
--- a/drivers/clk/mediatek/clk-mtk.h
+++ b/drivers/clk/mediatek/clk-mtk.h
@@ -264,6 +264,8 @@ struct mtk_clk_desc {
 	unsigned int mfg_clk_idx;
 
 	bool need_runtime_pm;
+
+	/* OF probe only, do not use this from pdev probe */
 	bool populate_children;
 };
 
-- 
2.56.1


