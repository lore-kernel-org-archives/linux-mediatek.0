Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2104D606A31F
	for <linux-mediatek@archiver.kernel.org>; Fri, 25 Dec 2026 16:49:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rq4ecMfg;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a8/WwurV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hJYGQa+/KnvHd4u4OvoODxenOETUbrk/gedeJTijuoQ=; b=rq4ecMfg7KMeqRFxR3OgUC88Aq
	dxXOEkBOrNMFdmhq3Btxgr53H7WQYNskc9qaKY/SeQ/3tm2qGUgP10tfBZ2Is3yD4TfzygIV311H8
	vjYTUM6AnDcDicPm773v+nnw/QvVbS4SUFTtXDF1S6TRSrbRDLLb+e5jtQIkWADt0eJBQwld1l7jh
	ty9eN9Vl5lIaA5SrwcC+2du/FWsM7DIPfQiQCW5ZL9Jsjl7+QEh7BZJIxyNNcxLH04e7CUqZHomUw
	4V2FwC52q5Fr1BJDwHHOc0oQ4LZo3QFHrSSDlDE6Wsu2Xq5Az6CtlhSyodGds/JJbuySFhvEjnjaS
	qKGmfOTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh8UM-0000000GZ0i-2Ckf;
	Fri, 25 Dec 2026 16:49:54 +0000
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh8UK-0000000GYzq-0EXV
	for linux-mediatek@lists.infradead.org;
	Fri, 25 Dec 2026 16:49:53 +0000
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f7470ce351so35868255ad.1
        for <linux-mediatek@lists.infradead.org>; Fri, 25 Dec 2026 08:49:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798217391; x=1798822191; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hJYGQa+/KnvHd4u4OvoODxenOETUbrk/gedeJTijuoQ=;
        b=a8/WwurV0znnc6n8vRSG+rC1CbvQuqiwlZ3q6bvPjdeJGZVpcq38X9snfKiujXJS/L
         k4E28OBLLscoNV2GLXnahcv0FberoPEPlWMjK6aIf1Ht9M776NTPXl9f+gBPvvHMQ9nv
         tMdGLCreUk0w6gmYf3w3dzc36SbP4UOLmWU7dtdVadMRw+MDZr4caomn4CRIexmSNOM7
         ciqOojoJnmkG8md57JEaFI/77WpSB/1ikRZ2Xd3aHktJS0CrI51QpEQmhSWj0+ENaVNz
         GWUjJJCxVHtW8YNyqmA/u1QV9Fatk2KOdmIX61V8QsboIy5aDi+Efb08XqmsQ4TgivpL
         66PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798217391; x=1798822191;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hJYGQa+/KnvHd4u4OvoODxenOETUbrk/gedeJTijuoQ=;
        b=PycB9C1tGNP2gFuo698vue31m4hG/DZ4bmn7eAYRrCmOxUYqza40xHeC+uDGejRitQ
         hWBuO5gekvmatUAfLBrMZoHypvDUhSOMQ5FbaMy8jZq5D0YqR3QO4YDp41rc7zFBvpPO
         6Xl8yVYhoiDZD92IXlaSTCPV+5WHXI6uHgkGtXwhrjEcgh3qkptO4K+dc9GL+on5ZXsi
         dJVu5qJnk6SNZl+N98Jlt7LK2aou1mX5v0VpTUuMyGHCpUPwFC+Ov8omYAjeutqbLqMu
         QlzM+6OG/duZ2d3Lo9GKNcIiJOf5z0yV2v1OTc5TuQZADG1xUfdF7HE0OCRUHLV0bIR7
         bJRQ==
X-Forwarded-Encrypted: i=1; AL+hErFfKJ/xZeXIqPD27q7xxK+YW4+zeiCiq+uarjMf9YNM8Ye9hCpQ6SPBWJLhPsgxNtjEppS1P8ajbPcvxzpxGA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEMtEMskLqvKHCWfq0Mo7AGygiKtUoYdT1d2n3t6niqS1/5IfpM
	RjTpGKrKGEvkFuqNW+CnbQlPF+YCldz5HQFGjDhHZ5JPduW9CQrJM2zW
X-Gm-Gg: AZFdTZdDOEPnShobqAvjJIqaNNbrkc+Ksbv7lQigaiQVXgFpn5pDVWnt3F82pDuyTCg
	B5Gt21GZDU4YTFzZ6/ReP4llTpe9m2hDRUOj4zAHrYokXK55KKulT4LR6cbUu95gydcIrkxf8rm
	3jvLFw16zdvCGDOp8Jp4a/9N0auBi3usviwouaZcMTGPTFg3/eP65pfB58nPryhJSY60yS/nkar
	bg8LGYzE3cjGpB6b/YgI8Uud8dznUwcSd9XBkk1+AqSEvXo8KmgSVplqseTyPhHW7MF6huwv6dg
	K0Tq+LQ77JsuZB/iPXxxSVvQRTmN78zr6i9tvk2z4L4Ir357T6cQJSqtLm6J42kNkVjqBswlTfE
	xq9kBQ6eMlmP9Z3NFvpbvAqUx4bkiqIk3ZhHrbGFBi/6i9mS7HzViEu1j4dTk4m5+hqva6rAKe4
	E73tUwz/bPiVUzPm3iIeWc13oZ8PPVZmeOs3im3ARe6qmzSU5kfwBmHICK6twjTfiO54TL6NWH2
	pXhR1W9O7ufYwUmnRF4v42WaonalX1o6koTP36A3fQyEhIGpHCEdaPxHiHMjpggABdg8jiGtsCI
	eNPgZoR2ZD3y5piD76iCkumMgwO6Apal3Z9rPCG9AJw0wXL36fbzAWvxMMg5IwOTk4Rv25bXGbI
	72pibpvEqRr1Fu4q6/30Wu7WPpX6kz+8ygcEx57c4tuaHpdRpBH6JRJoRKmG/KSAJoQ+BiurYGl
	88vsZi6CTFvk26Z00CssPlLS20KWUbkQw0hr3nVM002TtDRsutVBhMjJl4YrkvqGOs3Wk/
X-Received: by 2002:a17:903:943:b0:2f5:317:6712 with SMTP id d9443c01a7336-2f77210dabemr113377155ad.7.1798217390586;
        Fri, 25 Dec 2026 08:49:50 -0800 (PST)
Received: from chuang-Aspire-AL15-72P.tail34016f.ts.net (2001-b011-e00d-d45a-d6f1-3f54-eb44-6fee.dynamic-ip6.hinet.net. [2001:b011:e00d:d45a:d6f1:3f54:eb44:6fee])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0644bf3sm128151565ad.70.2026.12.25.08.49.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:49:49 -0800 (PST)
From: Pin-Chien Chuang <1a2b3c4d5e17@gmail.com>
To: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rice Lee <ot_riceyj.lee@mediatek.com>,
	Macpaul Lin <macpaul.lin@mediatek.com>,
	Eric Lin <ht.lin@mediatek.com>,
	Peter Wang <peter.wang@mediatek.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Koichiro Den <den@valinux.co.jp>
Subject: [PATCH] arm64: dts: mediatek: mt8195: Set UFS lane count
Date: Sat, 26 Dec 2026 00:49:38 +0800
Message-Id: <20261225164938.890426-1-1a2b3c4d5e17@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_084952_097570_25CAFD2A 
X-CRM114-Status: GOOD (  11.98  )
X-Spam-Score: -1.8 (-)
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
	FREEMAIL_FROM,FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit e72323f3b09f ("scsi: ufs: core: Configure only active lanes
during link"), the UFS host controller fails to probe, so an ADLINK
LEC-MTK-I1200 (MT8195) can no longer mount its root file system:

    ufshcd-mtk 11270000.ufshci: Tx lane mismatch [config,reported] [2,1]
    ufshcd-mtk 11270000.ufshci: link startup failed -67
    ufshcd-mtk 11270000.ufshci: error -ENOLINK: Initialization failed with error -67
    ufshcd-mtk 11270000.ufshci: probe failed -67

The SoC has one UFS lane per direction. MediaTek's factsheet for the
MT8395 (Genio 1200) lists the storage interface as "UFS 2.1, 1-lane" [1].
Without lanes-per-direction, the UFS platform driver defaults to two
lanes. That had no effect until the core started to compare the
configured with the connected lanes.

Set lanes-per-direction to 1. R-Car S4 had the same problem [2] and got
the same fix in commit 8dc2615d5702 ("arm64: dts: renesas: r8a779f0: Set
UFS lane count").

Fixes: a28f98103890 ("scsi: arm64: dts: mediatek: mt8195: Add UFSHCI node")
Link: https://www.mediatek.com/hubfs/Factsheet-Genio-1200.pdf [1]
Link: https://lore.kernel.org/20260911073058.253000-1-den@valinux.co.jp [2]
Cc: stable@vger.kernel.org # 7.2+
Signed-off-by: Pin-Chien Chuang <1a2b3c4d5e17@gmail.com>
---
- Tested on an ADLINK LEC-MTK-I1200 with v7.4. Without the property the
  root disk is missing, with it the board boots. For the test the property
  was set in the board file, which gives the same device tree.
- mt8395-genio-1200-evk-ufs and mt8395-radxa-nio-12l enable the same
  controller without the property. I could not test them.
- The thread in [2] asks whether other platforms are affected. MT8195 is.
- I used an AI coding assistant (Claude Code). It found the cause from the
  boot log of my board, ran the tests and wrote the patch and this text.

 arch/arm64/boot/dts/mediatek/mt8195.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/mediatek/mt8195.dtsi b/arch/arm64/boot/dts/mediatek/mt8195.dtsi
index 9aaf8b6edcb5..6f96f89eab5d 100644
--- a/arch/arm64/boot/dts/mediatek/mt8195.dtsi
+++ b/arch/arm64/boot/dts/mediatek/mt8195.dtsi
@@ -1489,6 +1489,7 @@ ufshci: ufshci@11270000 {
 			freq-table-hz = <0 0>, <0 0>, <0 0>,
 					<0 0>, <0 0>, <0 0>,
 					<0 0>, <0 0>;
+			lanes-per-direction = <1>;
 
 			mediatek,ufs-disable-mcq;
 			status = "disabled";

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.34.1


