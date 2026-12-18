Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CAE8606A684
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 15:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jeiToOt4;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=A5PMY+So
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=0RrVif/gOW2+NiwJqwS/PROOUAUQ5T+DotVlMWMpIAk=; b=jeiToOt4SXxJuTuVwVgIGlfee4
	cRavZN88+DKC/XsqOkTGGS5stTlFiJoMl58ItrAykrBbHAxaP1B72fzgLk5q8ZM4I+C1hIHctNpYc
	YEArPO1+RRlGwIFiiT3D3xXmPn+YZGx7AEfNY7tMstxArjEaXCp+U1DL5Eg8kT2KMbkqXTwNWhr2P
	EsOiu8zAoKxi0cZAchu5t4sbcBhC8GSsapF1I7V3h5eX0ugkSYsIaXznQaM3ZNkBfsc8/NBMR5qnn
	0sLYvaVPKQ63/vyviqahQiW3WXFYo5x7JcSSYVDYk3pfdRrn84Kj1Sb6kUu9K2yQynPblMV7S+jAE
	sMn42msA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZsN-00000002v5U-0YTI;
	Fri, 18 Dec 2026 15:28:07 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZsJ-00000002v4J-2Jeq;
	Fri, 18 Dec 2026 15:28:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797607679;
	bh=qrRVkJIRhVoFQOCk+h3CjGWeJ3hdBgbaIKPCZujtSjI=;
	h=From:Date:Subject:To:Cc:From;
	b=A5PMY+So/hcT/ABMnw4eLubA0Ac4v9lqvkG+VsdEPNWylZp7sGPPo1yL1mhfXVR/X
	 wg/oyU8VMY6UaRFG3tc8t1hyDQA28b9+bYIAAxGGTLseUg92MUMbKS+NwVYDJRPvDv
	 cvAOICUtZPo4eXj6QXeCEAETsbDBPUXKgUcVgZ+XCt6ZnmOT/dgBltvIHj8Reh7d6D
	 MdYmvP8iuCezqZHR08SmXNIuzMnk9w6W/hgPc0HITi/LV6gF5JPfbbpLZx+8W1CMLQ
	 aHO2xCaZ8jbi/FOU0+PivdDGPb24tjTS4qIj+sTcVzPo/6cg57wr04HPOu2oJSxwiP
	 Oh17hiNVbmHOQ==
Received: from johnny.home (unknown [100.64.1.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: aferraris)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id E3E6A17E02F2;
	Fri, 18 Dec 2026 16:27:58 +0100 (CET)
From: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Date: Fri, 18 Dec 2026 16:27:53 +0100
Subject: [PATCH] clk: mediatek: mt8196-topckgen: fix DSP parent clock name
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-fix-topckgen-osc-v1-1-8edb8192624b@collabora.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ML3bTMCt2S/ILk7PTUPN384mTdNKNUSxODRNOUFMMkJaC2gqJUoBq
 wkdGxEH5xaVJWanIJyByl2loAG2cHT3QAAAA=
X-Change-ID: 20261218-fix-topckgen-osc-f2e940a5dd1b
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 =?utf-8?q?N=C3=ADcolas_F=2E_R=2E_A=2E_Prado?= <nfraprado@collabora.com>, 
 Laura Nao <laura.nao@collabora.com>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 kernel@collabora.com, Arnaud Ferraris <arnaud.ferraris@collabora.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1061;
 i=arnaud.ferraris@collabora.com; h=from:subject:message-id;
 bh=qrRVkJIRhVoFQOCk+h3CjGWeJ3hdBgbaIKPCZujtSjI=;
 b=owEBbQKS/ZANAwAIAdPrtZZruZGWAcsmYgBrJVD+lKLXiqRgajhs54LoH20NxX8FlkQqRe1aJ
 yzLvx9qTA2JAjMEAAEIAB0WIQR5bbOT3D/0AiK26iLT67WWa7mRlgUCayVQ/gAKCRDT67WWa7mR
 lnbzEACdQdLTyGEdmAxNnUujX8YoqVD4ruG23IKYsimMsUkzLqE3Jx1IGKLol85X4naXE2XZgCk
 B/ml/e26/zp9d7B7/v3D0H3jVoi+s2hhNlYyyX8k39iBhB9LGf2Y/E5quZnjHdLhVe5S8VkeI3i
 kjc9CisXcoq4DwuUx1Xow7EJxlxlGvAmxpPYYLGe6S43dGsAwOnvHv93neMdlgV9v7DD5pfUALV
 VOiDqTEqLKdFsRvkC7KPVKRahYHanw8SpQHw86Xv0w03ptnjL6GUe7vG0RTLZHbEA9hR7aLsij4
 ce8gQZ+UfGiQVe+aO4E2gRyWpQLYYqdMGvj5BWbaJeYpHrb3zUmzenZTZJskNLLTvmKadZEYdRp
 DO+FUCsFN15vHLxzZyef9lI12m81hfHwvNq7EBIIpEqrC9WFLAlS43mIcWHT0lpwGrqiBqgFSQ1
 XxY+D4V3HVOVcU0IrDYJUMsREfdvEUfpmRIBoNTau07kZMLcmeyAkbR0aKCbpNEwqmJ/i/C1REo
 SLSy4OlOyXiikdooLnhHk4WDxS/8WdvtOZONc70fEh8WdXk2tkcqhW318MneqUlSC+LxLnRv0Qc
 nPx0710J0cdYpO421TfeVI0wzdDPEIz2rwMwOL4QVf13u5JdbGZLLcdCPBFnpVINGd3UdL5KWFf
 xBD+YNjHSpzLmwA==
X-Developer-Key: i=arnaud.ferraris@collabora.com; a=openpgp;
 fpr=796DB393DC3FF40222B6EA22D3EBB5966BB99196
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_072804_666725_F253DAE9 
X-CRM114-Status: GOOD (  10.26  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The last entry in dsp_parents[] refer to a non-existent clock ("osc"),
which only exists in downstream drivers as a fixed 1:1 divider of
"ulposc". Fix this by directly using "ulposc" here.

Fixes: 895ab0134d64 ("clk: mediatek: Add MT8196 topckgen clock support")
Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
---
 drivers/clk/mediatek/clk-mt8196-topckgen.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mt8196-topckgen.c b/drivers/clk/mediatek/clk-mt8196-topckgen.c
index 6ace11ef6b69..a5436e97d793 100644
--- a/drivers/clk/mediatek/clk-mt8196-topckgen.c
+++ b/drivers/clk/mediatek/clk-mt8196-topckgen.c
@@ -382,7 +382,7 @@ static const char * const dsp_parents[] = {
 	"univpll_d6_d2",
 	"osc_d2",
 	"univpll_d5",
-	"osc"
+	"ulposc"
 };
 
 static const char * const mfg_ref_parents[] = {

---
base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
change-id: 20261218-fix-topckgen-osc-f2e940a5dd1b

Best regards,
--  
Arnaud Ferraris <arnaud.ferraris@collabora.com>


