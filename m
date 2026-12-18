Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF531606A6A8
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 05:02:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qqenc38g;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FakVH1pL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=94l2QBFHyQJN/dWMF1aQr3y4ARX7rDHp7cfNLyfVJH4=; b=Qqenc38g7Zp+sWjYgX6QflB7v9
	dxaNl0YL5CQQ9u4taonKfrSydjQ9LQGGbVLE1UAB1DWeQpWY89gwziKPxVdh6sIpKfsPdF42UFODd
	b7gp1XuOAoSlRVRlKp8HnmxoWc7n44YYj0KGsrQPG65tHUweRZgTDx+mi9RNGVKNXA3SWMxAnJt4I
	sKDhiBvjQrc1iyJp8+aCCZrzKqep2IbDm3trWOurXzqFj0vOTj+fBRhAgHBltT/m8z653kEZoGoJN
	wS472pvZUVwyf8krAy6Eg1c9lQZYX/5kTpgfz12fTn/tPSr81fFFDU0mDwMAIG50wOHHePWfL1EZw
	zMelSWeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQ6r-00000001CbT-1OwD;
	Fri, 18 Dec 2026 05:02:25 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQ6q-00000001CaB-0Y3h;
	Fri, 18 Dec 2026 05:02:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 39B8D601C9;
	Fri, 18 Dec 2026 05:02:23 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797570142;
	b=pxGUvmyHs0EqmLF8RcbZ50OUoUWlp9g37N09pCmvQmw0hX6tRlShDYLWXQk0GEKCEF9k
	 B6g2J3AseUz0z7vl3cldwGWxuefoRieP+fzWGlLR7TEeQNTC9CjBvEAT1SkRZvtgT2dH7
	 TcvvJME1Cv6sTkn9FrtU/2E3lasZMfECK0Jc3fykzMEjpGSIFDSNt+V8KLLljMpduBaUS
	 SGSWmjldVEyjsSczOLrnhc84Kb/XQUExATfUYUOGtqVYO3IJLY8ZJHczj89wdx566XNB0
	 XPs86GDHjS2eVVmUVHijPuQIr3Ky4ahVdSCTF77ZmvSh7SlxpGuCxMTtY0qwTgsUR5w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797570142;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=94l2QBFHyQJN/dWMF1aQr3y4ARX7rDHp7cfNLyfVJH4=;
	b=Qno6WkBYP9i3DRAruGX92DeFC25OcnmPyDaEXyzmjbi7uqmhOM7xgloInTizTH6mnpQn
	 /LrBU1WEhLCGJaQjt/C979zgw41rDDHpckRY77yRe+Mu2MzxhZ1VJZugrfObJNmAaDPDz
	 F25eoMRKeSAC10NJWTqG4jcbDpLUghRhL6lgtJpHjnivT0c+5VhdEJd3MsTT98+uOS02g
	 N5rBqLS9jtj75KKMQNm1QB7M6URvXArD4YWN/ovRtQRkHLLgTks5BE3Szb5BxPRxSrs3C
	 V1/q3OCEkglzGHN2wd+lykCF2Kd3VLLKQqOdZGdjAsCArVHnIwg+Un7dmK/1bBPPiBA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 65B8D1F000DA;
	Fri, 18 Dec 2026 05:02:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797570142;
	bh=94l2QBFHyQJN/dWMF1aQr3y4ARX7rDHp7cfNLyfVJH4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FakVH1pLvCThSiRkGVD1H2U9r7zH9VDcsOseV5vMlslM4MCJGRNaJKbi2iCch3U5l
	 yX+8L6SC9NEdxzfWaCHgDsrQmdIiqZ4VnyRgMlx8wJ77/pIoMo3FV4/w3YSxguoSa+
	 TJzsc1Wcofcm+nPYIfHK+dMbYc2PccLIDPBGnZGy/GAAEBfayDxOZDwH8o4wF7tSCI
	 defffkFVoGsB595mNLC6zRE7TnuinGAYVSV0qRBsc/pZxhmGrPZPCkLzLAE96mYnRq
	 sv9qC6Hkd28E7soUaaro9sEf5pXE2P+HEXfl6yWYUE5wFWTtVPM3xqKlwPIgyJ/eoN
	 UlASe+7R2nFgQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E55B447460;
	Fri, 18 Dec 2026 05:02:21 +0000 (UTC)
From: Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 00:02:07 -0500
Subject: [PATCH 1/6] dt-bindings: arm: mediatek: add Motorola Moto Pad 2026
 (sycamore)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-b4-mt6835-minimal-v1-1-3020a777e8e6@gmail.com>
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com>
In-Reply-To: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-watchdog@vger.kernel.org, Haipeng Lin <jimmie.lin@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797570141; l=928;
 i=jimmie.lin@gmail.com; s=20261011; h=from:subject:message-id;
 bh=4bzjWdqHuE7vFx8S/1kza+vFL/5cilJirU2vIYvMDc4=;
 b=0jZTQIAtX+knRkUC/jVrnQ90Z37jmk2W16oPctXcwwIwpu2dIV/ZDmt7spty/S64Rjyqbly+O
 cAgWE1lGPSoAOlwrgjRCzlReIjgYHXr7cLMxni3U6kOKGiMSLnAY0Ge
X-Developer-Key: i=jimmie.lin@gmail.com; a=ed25519;
 pk=3KDRF1RQ/9A7ZUVTdRVEZnVrGltdmq1bRocsOYeXezI=
X-Endpoint-Received: by B4 Relay for jimmie.lin@gmail.com/20261011 with
 auth_id=1164
X-Original-From: Haipeng Lin <jimmie.lin@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: jimmie.lin@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Haipeng Lin <jimmie.lin@gmail.com>

Add devicetree binding for the Motorola Moto Pad 2026 (XT2575),
a MediaTek MT6835 tablet manufactured by Lenovo under the codename
"sycamore".

Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
---
 Documentation/devicetree/bindings/arm/mediatek.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/mediatek.yaml b/Documentation/devicetree/bindings/arm/mediatek.yaml
index 180e6e4948e7..dccdc610c935 100644
--- a/Documentation/devicetree/bindings/arm/mediatek.yaml
+++ b/Documentation/devicetree/bindings/arm/mediatek.yaml
@@ -72,6 +72,10 @@ properties:
               - archermind,mt6797-x20-dev
               - mediatek,mt6797-evb
           - const: mediatek,mt6797
+      - items:
+          - enum:
+              - lenovo,sycamore
+          - const: mediatek,mt6835
       - items:
           - enum:
               - bananapi,bpi-r64

-- 
2.56.1



