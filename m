Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41269606A69A
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 13:45:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=26LKMRew;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=beBGf3es
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ef0nRF0hQa7fzGp2oic3F7R5QIXefjmv44Arp1Nd7xY=; b=26LKMRewi8jIKR
	U0Y3wCE9iTby3VJ5j+ed1TFweKTu/HKpEt1+gG64uua40kuvnYn2ntXNZDPfqQosVDjhNoPC805Rc
	1GGFK/zAufIDgIA6bjRz2KKR6B3gLWjelGZJdnnGlmvEm+s1KwhQ2eBCsRtJ21ehT5FFfkAn6zvFa
	aYBozmln3/zifb1OuYO12jB2BYZeA/+w8V6/MQYzn35e8mz5MBp6/xuVtdfXw1oIbc8ene0S6+pXL
	MdUb1QCm0KTfkGxVhyvOjNB6rVEcZw/xNgsuQvGV0hWK0xgBNE/r1UI5C2sksp7+cTDHMr35vDz2J
	gW+mD61Kw8sbLXomfIcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdhN-00000008B15-3jDg;
	Mon, 21 Dec 2026 13:45:09 +0000
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdh0-00000008AhZ-3VVs
	for linux-mediatek@lists.infradead.org;
	Mon, 21 Dec 2026 13:44:49 +0000
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-3869f03af6aso159219eec.1
        for <linux-mediatek@lists.infradead.org>; Mon, 21 Dec 2026 05:44:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860686; x=1798465486; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ef0nRF0hQa7fzGp2oic3F7R5QIXefjmv44Arp1Nd7xY=;
        b=beBGf3es6IV2gIBkjqe2tLrJNCq59/KRBeUPeC0fRccr2t8RLSmUCj+b/yn6dEcH09
         nxIjgn4sqq6+455buHa61t38CwBaqBPdk0eJ6r3clmwJLBT+EXyAWlsvA5R7k6g6sQvx
         e4KiNnBYLgEOueRYIkUhMjlsH1YrmDxKKECsKjyaccnEwS4m39T5ZK2fClNvmfMogZvw
         fKAsO6HM/YNPAYoCB1wJQvZENkte5aGhGvLai6UmGZvSw8KHExMuGGgK6SIksRt50RmG
         ZG9Q3yYfeWY3NQ4hH2Hka2J6s9sZlaZfjo02HdfUk8Hp3R1VljouVI+fqXm7noe1jHI2
         SZ9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860686; x=1798465486;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ef0nRF0hQa7fzGp2oic3F7R5QIXefjmv44Arp1Nd7xY=;
        b=kLT8nrstswfvoWrMSSeEdeaxGRO6tXhORIC7ybgLV4tfDn+Vthy/9CoZ6jwhwbNCRb
         E64+Y1f+7ydhMdizQQtwhY6WVeasCxpDxIlGNkHdaFjULosrmuHZ+X/Z9jYP4qyh6Z+u
         lcW6a70T0yYFOHSBpXuTk6bZtP56I2wXdZeul6Rdnsbk2WjVMG0J+crn1uGHIG55oVgQ
         /W92Ia7MXiV/VZavB0JjwjiTrFUJAW6/Vs8b1sy9C6r7LQD9u2lipmIHUbgI6fa47n3+
         VPtPLQKH7ZdxrOoLtS4PN1isu1bfA/OZuDyzLHgUWPY0+r6EDB0auTBJrpdff/W5u9nU
         MPUA==
X-Forwarded-Encrypted: i=1; AL+hErHWnKptO5B+1y2jCpqKlQMpXxW9UuUw4QkiwpIwiQs7g7eu39tfN0Nk5bLZfAk2YBeuabQ/wB0dGD3NCxTZNQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFd0yg6OcTY23apxiBm+mtSc/wIZpCAn4sGaBmaTgEy0TuqhhEG
	3m/Rut42lwM6jKP6U51ws0rzDOe7vpQ7cIuIbusGBVHN3jghiJLz+Bss
X-Gm-Gg: AZFdTZcOR03rx3RXqOr/HAfyV64ntv+1jOEakA2VSNH/wgj+q6/6pgFmGvsJMMQM349
	dccvuIQBh2jxGvnOjIZRi19gk7NAeUUKwkS1CvLAG3J1co9Gwta4Y6MVpAB++YXe3aoj2q9a1dU
	2hCa8lheCO6ca4uKfWbXI9ohmNQ27UjPFoaG+vU6lgLjkfGzrYPaXjLFlQ5yx0Kot1uC1+FL5xo
	zuJ8mx06S8MFEe2N3YHSHKb53wJCBA5bRkFGOccjSlYwCfuK3zeeLb7jCBvCafysGmv3XLkM7Xl
	ZBjQ7d4TggdBHg+/tYIldfB9tXUGrOR9SpKWeJAzHeqiJHn+JHh/251k7X8EOdcK6vgRvgcnSuS
	fwhwPIzMAxPo7Q/hi7UWycnToC4o3nPS94jUTQ/B7k02W2p1Bhd5JmlND15W1MBW7exRkBOsW0k
	qbm/R059peu1u01GX+LbckhkuEMyAj2V0AbtarxzUEW8KUYn39OGKzEyy7Ug6G49HziBGKXLpXS
	nibMdLek8BnU2kipo+0h5A5BwfGRa/AcIgQfsU1WWhrY03rLgm+dOqAI21NB6w/CJ+y2ylkhIRE
	BHhFFo9GCWDkUOnYtjhewUJfV0kO4Ypz7G7ffMoEeoQZ9KQXHEVxf8X6kBIfx8U=
X-Received: by 2002:a05:693c:2397:10b0:38a:bc08:b9fd with SMTP id 5a478bee46e88-38ad4ac6d65mr20331eec.10.1797860686112;
        Mon, 21 Dec 2026 05:44:46 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:45 -0800 (PST)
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
Subject: [PATCH v2 06/18] clk: mediatek: mt2701: Keep CPU mux descriptors alive
Date: Mon, 21 Dec 2026 22:43:50 +0900
Message-ID: <20261221134402.3672780-7-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_054446_885080_BD984EF6 
X-CRM114-Status: GOOD (  11.10  )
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

The infracfg clock descriptor retains a pointer to cpu_muxes
for clock registration and unregistration.

Do not mark the array as __initconst, as it must remain
available after init memory has been freed.

Fixes: ecc3a07f599f ("clk: mediatek: mt2701: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt2701.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mt2701.c b/drivers/clk/mediatek/clk-mt2701.c
index 5ea0c4acaf1b..73df452e1cfb 100644
--- a/drivers/clk/mediatek/clk-mt2701.c
+++ b/drivers/clk/mediatek/clk-mt2701.c
@@ -479,7 +479,7 @@ static const char * const cpu_parents[] = {
 	"mmpll"
 };
 
-static const struct mtk_composite cpu_muxes[] __initconst = {
+static const struct mtk_composite cpu_muxes[] = {
 	MUX(CLK_INFRA_CPUSEL, "infra_cpu_sel", cpu_parents, 0x0000, 2, 2),
 };
 
-- 
2.56.1


