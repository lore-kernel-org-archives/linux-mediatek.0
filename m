Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D156F606A327
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 06:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TiRSkGn6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h324+MZB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GbspT7sYp3kxywUH7IyPFfGbR04J6nIeiLF00v/MDnE=; b=TiRSkGn6E6DJFr
	yRItHAIlAcf8Ap5bx3+tRfRFKHxocnMbz48gpx3D9gT9+PgxwXCc2hXhn5z/IQzfpv62rGfk3r6FJ
	cJeUzJG5lnYHuSUNYR8lL/iL2WQCeBm+JMmVtNeD8YaIR8AjW4H9gTW74P+YTM8M2wIf8LEKH8KfI
	dBY7sRHfjGsl2RItBPJEGztLzK3EFEyS+CtmrHttqF2gbGoSoE6vl0HhUlmAGhWv+VNTqwDCtSVz1
	GBbnQZzdPiDoT6YOb10J3bFRz5J67IXHrLdNr/VduSRSCj8BrZA6blWKNOZFNG4BldBlI7Uw0f3bd
	xyGxb5b6LomiL8YfqEzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdidq-0000000CjIK-2N4e;
	Wed, 16 Dec 2026 06:37:34 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdidn-0000000CjEW-1Qox
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 06:37:32 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso9565735e9.2
        for <linux-mediatek@lists.infradead.org>; Tue, 15 Dec 2026 22:37:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797403049; x=1798007849; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GbspT7sYp3kxywUH7IyPFfGbR04J6nIeiLF00v/MDnE=;
        b=h324+MZBm6sZKLfrnIYeGsy/JUurfzFCWVzq9fPoD7sXSuL+UXGTWA9WM3G9q7a8Dp
         BLLbmMb1XeE/IsD5+AFE9ysRM9XMFkYEyN3KwIYUlFgSqGWcop3E88dhz5lAOp8wzBwe
         OLTIXh8iIw7A3vDl6wU+Mjrcsy0cybam7XEvPlXSr40MH2cHHR+CWSHqXF5RI85HT2dr
         iQHk8u7ieJFZzr7nFr7jUrgYnVzLk6ywsLlq3y4254BkjLJDXMNwSanMI/jO9Z+kI/DZ
         FR1qwIvmLJKb8I5c7k7DybfgMkaW759uBQXJ5qlTFLl+4j28rpNNirLWHI/gUvR9MQsR
         4eag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403049; x=1798007849;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GbspT7sYp3kxywUH7IyPFfGbR04J6nIeiLF00v/MDnE=;
        b=zTe7S7jDfSXXYBPWkMLhfSMK7S/8O642WyoS8kPyqP+v14LEHLbFII03W37YkliNC4
         UDgGsT/kplgmtRXQcdoOneNX7pGIeByr6o26EH3U7G+cCm1zAk3TyCjNfvZ/FVjBNI4/
         SGWaPoP+tSDNf4C9wKzr1Wos2ty1QFvP/VDgjZgqi2Dl6HqbpnJWdhLkXrYvYPFZxxRu
         xJwZEpRKaNqXvq/gPFTGh0CGPMSRtLfpIMbW+YP7YhKAG5KpvFxLk9vGSKcnXqNl82So
         E3T/vtY9tVrp+ZbdzqaxKCwHpBSH8/Y6lUm/0XvEZ08gKTOM4afJPuKcqyFBotG59W3R
         kihA==
X-Forwarded-Encrypted: i=1; AL+hErGVXi5kMOA9FlblZtBNoGTkSnV11jvVXP/B3QFU5Jy/78aKSI3w5Gn8gNq//LgJHaQVpqtPvnBN2bxoESSjQw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGfmqUTwXnKVeEGcrJ8BCiESXXVsMoMBA2USlF+gNJWtDVe67qs
	YPZzmlfb/JyZZl7pjDFdJTZXVrNXFlMG2LOU/seN3qE/Srr3gp799mcF
X-Gm-Gg: AZFdTZez6tk5/u8LwNHCxrjVeDZL5ne8FcS0DwL49x7blSp8JQ9qvIY/qMkeUbO7zcL
	zu4GRPw7pTIfqFiUTB3M3571uPiAKBM4erKcDYM++2hD7OLvzxLfEG72unZmIh177Y71Mu4PJQY
	IddQfQfP3KeHUzHcgOgvxlLBWjvvvarwEwkv3qqR+0AgKoJo4rIj0kk65QZBHokFzRV8tzGI6LA
	Ob+Z3q91GZ7nmZFwOHIsxsYFVNkwYp0qzcKEO+oMbWh36yBDoANLc6FylaoaoMmX9kAK6ICk/I5
	4ujr50TaNabC06H3P3ILuABkv5ZHP4Bt8hV76IrJGv+3vx26hZ5VstTwcLx4rQaW9CAu+ZO8bJ7
	hgg0L8tmLxAUjDIPxt6Cr0mRcdEdsVwGqDHboVsJyWnGZI2CvylyCdUdzH3y9OaoTEDwXxwfVK9
	gqXZhKyGP29lflI66MhHM41Ta6C8pfXJgGV57kSOh/VuS0GX1Ij8ogsopqXARneSB94GPRcQo++
	BuI0222oflXO+904TkfHZ7sv9JmrO581Xmn36Ml3Y+LjWFXoXiGgO0I4L+vbaL5UEPdRSiBBQPh
	1eEEwLXDDpmz1eLZjg9e1t4bkociXC7LuQDRNjN2LMr15lU5WGlOIw8+WS7UVcTRh8v5tVkmPQg
	re6etfMgVMJADkYw4VwuU4heAv3WxUbGaKdhaw2KYRAX/DSak5P3WcLA=
X-Received: by 2002:a05:600c:474f:b0:4bc:2f60:29e9 with SMTP id 5b1f17b1804b1-4bd92d1e442mr27219575e9.18.1797403049276;
        Tue, 15 Dec 2026 22:37:29 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm135870945e9.8.2026.12.15.22.37.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:37:28 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v2 1/2] dt-bindings: net: airoha: npu: add clock and OPP property
Date: Wed, 16 Dec 2026 07:37:11 +0100
Message-ID: <20261216063717.1771359-2-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216063717.1771359-1-ansuelsmth@gmail.com>
References: <20261216063717.1771359-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_223731_505524_0EBD210A 
X-CRM114-Status: GOOD (  10.29  )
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

Permit to attach the NPU clock and OPP table to the NPU node to permit
scaling it with the 3 state of idle, nominal and turbo mode.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
index aefa19c5b424..da47bb58ecfa 100644
--- a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
+++ b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
@@ -23,6 +23,9 @@ properties:
   reg:
     maxItems: 1
 
+  clocks:
+    maxItems: 1
+
   interrupts:
     items:
       - description: mbox host irq line
@@ -64,6 +67,8 @@ properties:
       - description: Firmware name of RiscV core
       - description: Firmware name of Data section
 
+  operating-points-v2: true
+
 required:
   - compatible
   - reg
-- 
2.55.0


