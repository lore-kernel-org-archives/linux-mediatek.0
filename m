Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 316E5606A31C
	for <linux-mediatek@archiver.kernel.org>; Sun, 29 Nov 2026 01:50:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uFLN5wZY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rx5qmuy+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SoIK+pGyTF/yB6+ncd+7RFRH+m8FzRAqw9a6v/kQYAo=; b=uFLN5wZYx2S4BR
	aeALflYoWH0L4AIBbn6iYULpB6T9XnksBUXkdF+ks9nUjVFq7yq4FhMCQd0tiYJwWNLKB1HdlIwcn
	ZGNAFjxBPqBZ/eqrvxdhPDAyKT3rCR9IM2702jgqvKVpH2RchPPsU8CU6S9TEBAIYOnONhkzAWwN1
	1JNKTQNx7B4H7G9ZYAA9uqcwZ7K3GR9twh5O8ZkTflUP2erLktpwUunTffjNe8qsqy3wlHdEeIxVT
	MubVscwiQnDvoQmeS86YUREOkmrieKXg/YwpAoMYuSYjbQIboNoSblDTJXAZrvoCvhE8god4d/Zb5
	5tL1QOYCmIatQGVUWHRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU3e-00000001S8r-3esk;
	Sun, 29 Nov 2026 01:50:26 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1w-00000001QmG-3wyb
	for linux-mediatek@lists.infradead.org;
	Sun, 29 Nov 2026 01:48:46 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-386bd881d39so853669eec.1
        for <linux-mediatek@lists.infradead.org>; Sat, 28 Nov 2026 17:48:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916920; x=1796521720; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SoIK+pGyTF/yB6+ncd+7RFRH+m8FzRAqw9a6v/kQYAo=;
        b=rx5qmuy+Ifgn2ZpCu/5h3EqfiHfz2iIbb9Itp6UDMv2yJYI7QxLrNRs0V7SP1VMwaY
         oFHvIp4WJRZJ7ILX43DuB8ADCknPPrcLbFslmrw5GkxgGywfa0flfm+FfGCdO6VjMlGB
         eun3DfbsvmHC/62MhcU8SieaSIPdSagmJKiqB7aKWMb2dTw/1/Ce9aQLLxWjhKV+uCYH
         /e1DsbvyRLKn1xxaya+r+Ua5ocfbS/n6E0sW4XcSGdAbXwln28N9fR+G1SyoWTrr1AXd
         0/X/1osPUzXZRcvo/qOjaCb/VmlRBtSjjcVeyJeGkoFjgRaYaQr3/LJeCToxvM3AJ+HM
         fruw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916920; x=1796521720;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SoIK+pGyTF/yB6+ncd+7RFRH+m8FzRAqw9a6v/kQYAo=;
        b=KbaV1fyGsyOgeeQZSQ1sjwHWp7xGxaJKMH+1GAvVAmdPdhKjgJ7WKrvlXL/3gyOGC5
         vn3U7uApX7WdkTWBbQjQucFS9jaDubdEuhinVVBfpfF62Pj8QYw8MXrtklLKF4nwXD5D
         5KrnJi8ucFHqH/zXjN9dfIpx4jh3atYrIO3xn+y9ho77n447+r5EfcQYP1/gmOQomQk3
         eSIPeCoAn29bRM//T48X8zWLcMJyHZgNOBFqUTSHdLfZt6igdwT43JLIU4S5Ax7jMaId
         gR5zjkcgV+uewHUrWWy2f9PRmpGgDB8hbfMgaLNpSeknEHKnUw/fSBpHoJZxD9QJ8mJ1
         j1ZA==
X-Forwarded-Encrypted: i=1; AL+hErHDrcG5Sd5pBfpeQLvLBoUz0Yp+D0AGlxb/Mv7CrtrsPnSxx5eSrppljV61u5DaLMZWAUBAQs5ewBD6T2YB8A==@lists.infradead.org
X-Gm-Message-State: APuU4Z8mlPGFdkLxTqQG4HG/iHyEI8W5Ftj+bE20Ez0AfTCjBw76gEhc
	hYFde7LT8nZ7yu7Eg6GuMGcGMiquiazrhG7+rUcM0ydmkthtbEEZFapF
X-Gm-Gg: AZFdTZd4nSsGGo/WeqQ8DwFS0+8NJIMvI3GAx5wTvfJ/4i7BfIUpNeVwQu/H9uRMszM
	iexD7v07y/zZAYkIyPVG1VFgUzu5zesPCn/keOTzYB4F8J93fR1g0yNSZD0du2COWnNzmy04m9i
	B1qYt+V+j1Hu6MZl9t467elNgVORbSpRVbqI/FHuNfxJGfZyfeoOnu5jyA/RBvpcMHTJM92dTG5
	+TCE9WRZk1NQw1K516x+hQa0ABLvPb8Il39+V6YMmct3fI/ZVZ2AYFXXyYaY3u3KyJ/h5r48rol
	Pgtk3UDafX2UKmf44k+sPoRrNlE6TahQrz3yBgOoB33PXT3x5XskgEUSxlqK8Fl/l8LDS6uslNK
	6jOvZYbQOPL8r/fmn9WEd56l2f46Np6NWHAIEvKDJAuOnl+akNuY95mDyxwPxPortitg9cF1Wq7
	k4+h+T+2jr3OV/wTTD8d+3AtA8CGSCzWJbX49hVBLshTbDz7Z2NCNsXQLyEfjjVZ0bU6dNn9+nj
	jxhW4wQ3xeqGvXTAVTHIE3b52gyLaUagG6+R9bl8OQ20LTeNdORyE6d9DqTjkg3pKivQerOXAW5
	wZ7oCyR7onRICnH4BgjAOQ/kduiSaIzZYAreOiQbHg==
X-Received: by 2002:a05:7300:bf27:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-3856c9a7dd1mr32202146eec.3.1795916920186;
        Sat, 28 Nov 2026 17:48:40 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:39 -0800 (PST)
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
Subject: [PATCH linux-next 22/33] dt-bindings: clock: mt7629: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:34 +0900
Message-ID: <20261129014745.3375923-23-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174840_994481_BF93A999 
X-CRM114-Status: UNSURE (   8.03  )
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

Remove obsolete clock-count macros that are no longer referenced
by in-tree sources.

Removed definitions:
- CLK_SSUSB_NR_CLK
- CLK_PCIE_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt7629-clk.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/include/dt-bindings/clock/mt7629-clk.h b/include/dt-bindings/clock/mt7629-clk.h
index ad8e6d7f0154..6c7acebda6e1 100644
--- a/include/dt-bindings/clock/mt7629-clk.h
+++ b/include/dt-bindings/clock/mt7629-clk.h
@@ -168,7 +168,6 @@
 #define CLK_SSUSB_SYS_EN		3
 #define CLK_SSUSB_MCU_EN		4
 #define CLK_SSUSB_DMA_EN		5
-#define CLK_SSUSB_NR_CLK		6
 
 /* PCIESYS */
 #define CLK_PCIE_P1_AUX_EN		0
@@ -183,7 +182,6 @@
 #define CLK_PCIE_P0_AXI_EN		9
 #define CLK_PCIE_P0_MAC_EN		10
 #define CLK_PCIE_P0_PIPE_EN		11
-#define CLK_PCIE_NR_CLK			12
 
 /* ETHSYS */
 #define CLK_ETH_FE_EN			0
-- 
2.56.0


