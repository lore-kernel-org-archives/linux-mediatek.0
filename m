Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C216D606A32C
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 20:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=azLLPF8U;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gj9SRoh4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fhdQyf6FbFbh0WyyBUC7EygAiye6PpyKpdmvafidO2U=; b=azLLPF8UhxUxFb
	2+/gxDLWnzWJCECKj3Z+p8m5LgwAPOtfsM9cXpf7SVGeelWCwXOIGgXfddArERLl4sBMOAON71R6F
	btfGJRF7wjXo+7Z7xijrSP3YW7skBudy9WB0/h0b3vIC7ogoaHdKviyBcgqUTa1Cxab1n1Ej9WJBv
	Oh/G8RDoKKGTBBfqwL59n9pWOAdOcLkntZDqifWVRiA9y95B6D9K5zLwPX3aPrxb3Ma7YXvtBH+y4
	Vonfkho17OUC8Jw0ACi3qrUuFQH5aP+Kpv9F0XzTjief0lWsexQzTC2g2V4hW0+r7XizxuiHeEIoS
	wsxp45WrhF45C+nZSQDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUBI-00000009Irm-1gnh;
	Tue, 01 Dec 2026 20:10:28 +0000
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUBF-00000009Ilm-1khG
	for linux-mediatek@lists.infradead.org;
	Tue, 01 Dec 2026 20:10:26 +0000
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c4395d31228so2123484866b.1
        for <linux-mediatek@lists.infradead.org>; Tue, 01 Dec 2026 12:10:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796155823; x=1796760623; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fhdQyf6FbFbh0WyyBUC7EygAiye6PpyKpdmvafidO2U=;
        b=Gj9SRoh4QwN/G1mhtBgAjPwCC6ZElrLYm7EAT4RvI6C9dps4yn4gzQ3sAa/FHyW8/I
         aR6agLhwzExCKgWjwc55lCc8QXsXMpauEez15MM+hzRpy5mF5J6nyNKeDlkKFEqRCL2P
         syY9dmaRuqSX+K8A9TC9zpLJaykYI4iFvEPsxA/Ftsf5aamayH4d3d1429STCWCjDYPO
         A9MPuYx5RJy3OOthElzcrmc1tzhZmVWkV6aiNoaD5JKThXpPvy+KqR1NWV6sR0dD9lkH
         eddhARtmPfaStB1tlBPD2rzQCXnzoAUzrTfqScJzBycAWKnaMBMYMTqHSicaCwElS9bE
         YHow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155823; x=1796760623;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fhdQyf6FbFbh0WyyBUC7EygAiye6PpyKpdmvafidO2U=;
        b=B7vGdfMYtI5tqQQ0hIRcaut/aBOuI8JVqbfhxhXHuRF8dyjzRWEDUOExaeFoYyZIfO
         H7RbveQLZTsKc4+0CwF6xzSc+pf+wBwzgFwKJMfCB6Snr6jpCOyrtg0nIZ+xkfAGO9Ob
         QBExqVJ/s2ZHs0lsfD/PTajgX5t/in0GyKkEPOZlAORaCI1H1iFEZC9Cm5alWd9R4XeU
         ZAILR3Ws/NVAxfrC11pK5CJy6gjPmTHWCmjr4o4mi8IiSXuAo/bTLnlmZxZgPKSbTWGM
         IQgjHmY7ZkgDz++XZM0WJ94ulKjBima/5v8PC3xI6Ga9DhRX46S+5DVR/8cK8kcbXcnf
         i5qQ==
X-Forwarded-Encrypted: i=1; AL+hErEidUSguqpmqvBrQmx4n5EcAyRAMA09xEuf4SH1A0vbahKMQ6VVUlYBNUWH04OW4JKud1beGaSlJ5FKfp2Pdw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/268oQgk914eWZtf9rFJVSfaGbcQpYomO7fzO6HaxsD13HkFrz
	LhbB1JmyS/tlyebQaM8A0eppNQQP6motgGhhY+1hvzvgtVbMocsYThU6
X-Gm-Gg: AZFdTZdGnpi5suTqLPLYWhWgAZrK8z00PkY9fX22jtVLwS0m0MtD6PhTy5l1Bk/pKcw
	Ur233UadRnMSrlbGuNmuiL5qAL3kBbdQSlRvMGuQgxQBPwTRFcSb3PFwjtwq1tmDcbemwZ6WQ7O
	anlJVYKO7G2UXVpuf4JcsQ8jMR3rvBfBIWqH44F8laLyoo18r+l0DOtfyDxgg/+bvnXxYhxoYaz
	uRDU5hbQi/hrjwicezAnELyAqNRABVAiUKtPdlVHQIAc8dWahIkXQPrjGWILno+bqlOkEsTPW0g
	6K9GfwiP5FnKwyUt4f71WRV/S739CkeauoTNdaLbTL3GmegWcSSi/iczxZGpPgW3hFO9OUM8jjV
	w4kVR62Hy9hUkM10dBte8oLYRmZElWYpWLCHgHH+LJILFQ2D6pGLML/1r2umqnvnnjvxrnZIU4w
	42gBNxvbY6HkRQZoqkjdg/re/yanjFWNPx+yKkwI2sYBmPDEhNHyKqMjdBv8JWsAw0gAho1A6yI
	+1gEYnIYG6981SpPyMhrGqo15ChD61FyhRT3UZVjj6f/bc0RxJ/f63Ud9z7cmdg+G7v3SZvxRGB
	FQYcoxB5kQK/HQFsyuKsznTzV222ctP84I0qWM1YiiN/IVSQLYHyznvRdkJuDBKn
X-Received: by 2002:a17:906:eb56:b0:c40:36ca:9d1b with SMTP id a640c23a62f3a-c513aab5575mr2417289366b.40.1796155823390;
        Tue, 01 Dec 2026 12:10:23 -0800 (PST)
Received: from [192.168.1.100] ([163.245.50.13])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm299863466b.32.2026.12.01.12.10.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:10:23 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Tue, 01 Dec 2026 23:10:06 +0300
Subject: [PATCH v4 3/6] dt-bindings: timer: mediatek,timer: Add compatible
 for MT6895
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-initial-mt6895-v4-3-a7079f1d94db@gmail.com>
References: <20261201-initial-mt6895-v4-0-a7079f1d94db@gmail.com>
In-Reply-To: <20261201-initial-mt6895-v4-0-a7079f1d94db@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-serial@vger.kernel.org, phone-devel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_121025_489095_3A00DE28 
X-CRM114-Status: UNSURE (   9.58  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a compatible string for the system timer (SYST) of the MediaTek
MT6895 (Dimensity 8000/8100) SoC. It works with the existing driver
through the mediatek,mt6765-timer fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 Documentation/devicetree/bindings/timer/mediatek,timer.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/timer/mediatek,timer.yaml b/Documentation/devicetree/bindings/timer/mediatek,timer.yaml
index 337580dc77d8..ee4af54c29b5 100644
--- a/Documentation/devicetree/bindings/timer/mediatek,timer.yaml
+++ b/Documentation/devicetree/bindings/timer/mediatek,timer.yaml
@@ -40,6 +40,7 @@ properties:
       # SYST Timers
       - items:
           - enum:
+              - mediatek,mt6895-timer
               - mediatek,mt7629-timer
               - mediatek,mt8183-timer
               - mediatek,mt8186-timer

-- 
2.56.0


