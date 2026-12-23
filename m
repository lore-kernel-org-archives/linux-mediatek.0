Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14516606A338
	for <linux-mediatek@archiver.kernel.org>; Wed, 23 Dec 2026 09:57:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z/2C1Vcg;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VlX4QViR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UMJIXRSHxgvLTWoQq7pq0iU7goHK5ZcngfrBGuVEje4=; b=z/2C1VcgycH+sm
	DcTJ1kqqm73ggxgEVhFDHi7CVD2lUXJlNommrzTLk9s6LJ9rZN8BN7w6BsaYXuCd7qemlfhw+7l2n
	Z6CpM78aw+CKv5v+LMquULun7SyXssYNSSTHHmK6oNR+I77qfjP02LIKe06D2utV29e90X+FWIEnW
	2vcbql4ZPuCL+EfCbKeKeetJ7dnAbToDSJGKdxaoAwvWm6e7NNtRJKHr0uIPyhisNL3crJiy9+0WE
	rqjuV7JMNArRCSsecrwIiaif6tvlleS9Gp2FgPC96f6d6x+RLY6scWlqsp8+5BNvfZ6JZt3BR6v/Y
	xEZpRMspiFYTPJ63lEpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJ5y-0000000Cvxl-3L4Z;
	Wed, 23 Dec 2026 09:57:18 +0000
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJ5h-0000000CvqD-2Inr
	for linux-mediatek@lists.infradead.org;
	Wed, 23 Dec 2026 09:57:03 +0000
Received: by mail-pf1-x42a.google.com with SMTP id d2e1a72fcca58-8f2384e6587so765051b3a.1
        for <linux-mediatek@lists.infradead.org>; Wed, 23 Dec 2026 01:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798019820; x=1798624620; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UMJIXRSHxgvLTWoQq7pq0iU7goHK5ZcngfrBGuVEje4=;
        b=VlX4QViR2qEfly3i1f3UkEG9SpJZB0zEkkPXRb+egI0Ig/ApfK0rFjAQZEgFwOgjM+
         OIYezPz5cYWOP3EgmjWqNBjP6Hjpd4RJ/jaO8cKJeB1LGfyATuRAepqNlIulNUY8GW/9
         Tqcbx+AdCzKQBgtDJlcJsAWLW7ADLkRTyjLfWKoEQmP0hkFRS1X6v30u1+KzlJG9gZAG
         Ucyb6r7oX9hetPkKqSiOq6gJsglVEpxuG+Hc4cSsYCisyPSvxzk9QAEdjI0ePS0plPYw
         xvjetN+iWvnw1NX/bd0FhZgnSVJsuIYwW4Nu7NmCObS6dOfJ+Pv4cDp2TXM+OMtqBwzf
         R3RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798019820; x=1798624620;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UMJIXRSHxgvLTWoQq7pq0iU7goHK5ZcngfrBGuVEje4=;
        b=2f6pj/pup/eGmFxLd/PIGu1s30KHbjTzC+z10wId47wf/92avWem/EM7CsZt62HfnX
         xo4nJqS4bvdIws60EbWArnHFvrvMq1slJ3zv8EAfIWYJNbSzg3ylNKV332pq4FTUoLKn
         9NLVL/v68PMwakz60O9ehHDQcv+3ZRTKjn/c3YbHu2nWbaaS2kO4B8oSuHBA85ReJ7cp
         9jwUhBpR1E6ojrpRXgIFXWRDNR1Wn4wycBUAVPykZpEiRr4TCbqUcerv5BAAt/x2dLP/
         /1s6+6cZUa7S7alGbH7ykgaADP/OlAg8IyXHzsDnrV7+1P9Lc1kqkaMCxLm1jR+dK3Z0
         KxEA==
X-Forwarded-Encrypted: i=1; AL+hErEFbR5j7l1zyKvaIlNYAxh7mnh4Dv92YmExwII+w0OJ7XPjmmcsKGHN9qEWyyx7EatsRZP3afkEtSF3rZbOFQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFXy8WiwzoGqXq59Mz45ZqdA0FO7udQBZCMQRH0YG40on2SgkSv
	66KG5Mr+Uu2yxiOyz0jgZrcwfGmD8FB6362fW+YCMWY99z7Gi+CBFgvv
X-Gm-Gg: AZFdTZeksykiXixCZnqQ11PST8iFY3yYuoyAIdHZJutBuAcFVnxOMdY3wIs1d/aUtI7
	dCdwtpc1nrJ+81BB5PG1/CRjP7Y64Lyg84g2/IThYseKCe3kPUNSjhY9kmXXTi8ENNs6jwdjCbB
	XwkPntycGZ3Oe6YitgeQj5d+f7lMOhTOloWUsZ+N0DChQuF7xuxhx4++I6h/a0TSkMxGXeptpvZ
	9l1WYRQWgodqcFNNgpvaX/1MNGcYhi8cTmXyrzwJnLpZTKbDAwoZ+NWqj447fnGpMBzhhS9n5yj
	6evxqrhQZ2rCKvwFnaP87BIrKhjo4UNfDWBzHomWwDIwCKHIc0Q1OrZlHmr820L84z7iV9SgUDO
	Q6s+Izlo0qGP5vT2AVLWq3FPPNlgRvQyj6pbN1PumkkC7C0Mpi6gyVeY6zliB/x8TP1puWNXC6L
	TWI/esg5JsqaoPiy0r39xhQw4bA+S+FoltkkUqBInuNsWMp301Z1t+DbnfNEfB3XaSxCqQ9ZKE1
	OL/vuDNGqD14QbloT1cUsCJR3sEX5l2EPvBdpqUgDFHIEzwZlE0VtUYHDymMo0moH84NEonqMJD
	isJAcuAKS1WJQbzcEwc0MZ2cOAK5LyE8soxstRdlrCfRVWWPb0esS71BaxrP1U0Q
X-Received: by 2002:a05:6a00:f97:b0:8e0:89a7:201e with SMTP id d2e1a72fcca58-8f274e29aa7mr4298827b3a.52.1798019820442;
        Wed, 23 Dec 2026 01:57:00 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460984d9sm10315005b3a.5.2026.12.23.01.56.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:57:00 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>,
	Chuanhong Guo <gch981213@gmail.com>,
	linux-watchdog@vger.kernel.org (open list:WATCHDOG DEVICE DRIVERS),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	linux-mediatek@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	Akari Tsuyukusa <akkun11.open@gmail.com>
Subject: [PATCH 2/2] arm: dts: mediatek: mt7629: Drop MT6589 wdt fallback and add reset-cells
Date: Wed, 23 Dec 2026 18:55:29 +0900
Message-ID: <20261223095529.953352-3-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223095529.953352-1-akkun11.open@gmail.com>
References: <20261223095529.953352-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_015701_599261_F61459DB 
X-CRM114-Status: GOOD (  11.30  )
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

MT7629's TOPRGU reset configuration does not match that of MT6589.
Remove the deprecated MT6589 fallback for MT7629 and add reset-cells to
to expose the TOPRGU reset controller.

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 arch/arm/boot/dts/mediatek/mt7629.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/mediatek/mt7629.dtsi b/arch/arm/boot/dts/mediatek/mt7629.dtsi
index acab0883a3bb..6ec10a295f0c 100644
--- a/arch/arm/boot/dts/mediatek/mt7629.dtsi
+++ b/arch/arm/boot/dts/mediatek/mt7629.dtsi
@@ -141,9 +141,9 @@ topckgen: syscon@10210000 {
 		};
 
 		watchdog: watchdog@10212000 {
-			compatible = "mediatek,mt7629-wdt",
-				     "mediatek,mt6589-wdt";
+			compatible = "mediatek,mt7629-wdt";
 			reg = <0x10212000 0x100>;
+			#reset-cells = <1>;
 		};
 
 		pio: pinctrl@10217000 {
-- 
2.56.1


