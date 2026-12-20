Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC74A606A333
	for <linux-mediatek@archiver.kernel.org>; Sun, 20 Dec 2026 15:38:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EAj0yqCI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QRgvzIHq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=u4AK+znKvwX1tLK5t3nKD399mv2DeCKlaAntx3Neumk=; b=EAj0yqCIF/WinxA503Mrdl4JpF
	fWdkK0wGKFIvkk3Gx/w+PBVS+5JMsNxmFbNjXw3L87LUm7Ydk/XQVZXe6R4QbtGQLlz/R2lFy2MiL
	2ZvljiR/hH7Dhn6aDF906TMQy5WP+dky3m+hK4YGKhsas/LjEBLgVzQ/UT4XLQRJ7rRu/SFge1CPO
	quMJssAI+2ngovPnfqBoEwWVg1TaRvEbBZZBohLNQ6eaZQLI1mIKppAv2Tu0oWk0Q4ag31xqBsGE4
	Z1NEEIvqDcVtRWUTCYuIy9C2Na+3Kn0aVRUPO6ELIPDxWYmEaAfCLGKXR3Yx0GijI/h4PNzP9fJOF
	ozxKn7/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIzW-00000006StF-22iI;
	Sun, 20 Dec 2026 15:38:30 +0000
Received: from mail-vk1-xa32.google.com ([2607:f8b0:4864:20::a32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIzT-00000006SsE-3hLo
	for linux-mediatek@lists.infradead.org;
	Sun, 20 Dec 2026 15:38:28 +0000
Received: by mail-vk1-xa32.google.com with SMTP id 71dfb90a1353d-5f1ce55e584so1635047e0c.0
        for <linux-mediatek@lists.infradead.org>; Sun, 20 Dec 2026 07:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797781107; x=1798385907; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=u4AK+znKvwX1tLK5t3nKD399mv2DeCKlaAntx3Neumk=;
        b=QRgvzIHqiub0+OO8r6DWXVEPk7viam7B2Gv5c7fhJ1aLnXkisDzvmthmCJHj+VsUhT
         dusJVzYozDzqXs1VxqiW0uBG6snXMnZUqAmz2bUAxypbfA43UyfLPUM3R7OvVLYuQCFO
         InwtXQgzNxCm0n+w+UKHRjK0WKzvBCzFNFt4V+0N2+0tTHsmUItbI2K4NQQtBl6RjjnL
         NHNwaZfZkHsBjDO6og81thiv/9rop5OA/aJT8kuRGqSExJ2+rEclLoe84xNumZmO8O+x
         KLpfCHGOR8TDwqX0XqWinoQxSrgU9uN1JSm+L9oh2vIiy0eU6S+gX/kTiaSvri5d07Jk
         80QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797781107; x=1798385907;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u4AK+znKvwX1tLK5t3nKD399mv2DeCKlaAntx3Neumk=;
        b=wJFhr0YTuVM53PiTQFRf9H5g/k+vatbh0kkFo5XjPxiXCK8KmoIzQHmZlADWhyJIj7
         fNmvKc96irWFhIpCmWF5QJqeEJXipiMhK4jyi8Alp2sIg4h82/zRPGgaNHHcJFnYSlmj
         EFSi+xeNDICCrjWD0XlGMdPmiZev4u5NrMskS/7yzJFGWOeAF03rX4LSwwuNF/xea3k3
         9MVTp3T/9ljsuKAKfxWoEJ9Dszgmkipd5RjZwLuqHC47dMJ+pa6Kg7ZoBgrvdkVlYEgq
         Cz7Tx9njizEZGFcLgB6bvt6eMYQIIqrb1E7lD+ozCC+U67nJG0YADTzE7Af1o7D0s5QV
         6A9Q==
X-Forwarded-Encrypted: i=1; AL+hErENY8hCbKWvekXDkE1CupPdrG7lQhFUMFpjUYT/Y1E2XsZBEVg3A2EDNI+smLn6WMYUjVZKPi3FaSh7ix515w==@lists.infradead.org
X-Gm-Message-State: AB4q+uEo12Vgo4ODdW80gC3xCNblZtnzC73KABx2/Aq+mWx7zIp8Nod5
	41YsFtSbA5AcQRzYpAW6far+Z9maaunr4+WR7Wa0uWWHZ0aWDHH7oS0w
X-Gm-Gg: AZFdTZfRpYzOiP/oh75C6tCsnje87YE8dqjHkaENbU/m2ackCr2XSTzosYNd/9s8Oyw
	pxQMYOryLsH6YP2it0msiItKRpH61pZNwJWrWtVMR6hdCboaafYr6x+lZqtIOzKdyAB2YA0d/zf
	cUFmMYgbSCcgiNQ5aUp3KTpZb4ovi1dLBamEhxRxBRz6KVCeXGi3HD2j+P+L2m/sUcrTWvhtITf
	zsI331cyGA/xzlrH8te3UYnH5b1TnMk1CGTO3pk3xXJ86/OZ7kF8PJSNRVSiswQYCgph9juEu++
	XIoYYNp7+PqlgcZsCKbVKd7+9uqGo8oMtmn0jFsJ/R/5XRvUfV42/fYguaMudGkdEdAumn9tNpL
	IdAKmPXOo+ZBjRjQ8mKQmjE/czEx6MX1CNYXuMXzkp93ZoFMfN1OZw4JOhUI3KInE6Wbb9i603t
	yMBSoHximmJQc+GalWbw4cZ5DQNUxJWKCe2qxneSYoQzv3GMsHLRqXDU5wM+kTFfnIrLoeFRQI3
	w10DJvVlW0gozoRWuDfeUXkvaX8xcCEsWleaeMsf6r3tvDVsq6/k8GnNuQxcVOAFZCextoWNxys
	QIrIjb6F2bdYq84X3UbQFRI7hBl1CFiFwKFI6uQRL2xF/UdlAmm6KfaYc3aDXxdbslK/32GlsQv
	OLLkpYaWXjtcC7OjZOfxoGfw5NmSriWUSESPzlFSx+YIYRv1cmmYVYTzroQuDH6gr946RlZ1hYv
	zTQTWORU9xStYSgGCASyP3SQ==
X-Received: by 2002:a05:6122:e22a:b0:5f0:464f:32dd with SMTP id 71dfb90a1353d-5f1d9f308ffmr1397085e0c.15.1797781106633;
        Sun, 20 Dec 2026 07:38:26 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d9029133sm1207866e0c.9.2026.12.20.07.38.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:38:26 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Russell King <linux@armlinux.org.uk>
Cc: linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH] ARM: mediatek: check ioremap() return value before writel()
Date: Sun, 20 Dec 2026 15:38:03 +0000
Message-ID: <20261220153805.26011-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_073827_918226_5C539060 
X-CRM114-Status: UNSURE (   9.17  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 1.2 (+)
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

In mediatek_timer_init(), if ioremap() fails and returns NULL,
writel(GPT_ENABLE, gpt_base) dereferences a NULL pointer.

Warn and skip enabling GPT6 if ioremap() fails.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 arch/arm/mach-mediatek/mediatek.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm/mach-mediatek/mediatek.c b/arch/arm/mach-mediatek/mediatek.c
index fd3a8834f..b3d22eb3b 100644
--- a/arch/arm/mach-mediatek/mediatek.c
+++ b/arch/arm/mach-mediatek/mediatek.c
@@ -26,12 +26,15 @@ static void __init mediatek_timer_init(void)
 	    of_machine_is_compatible("mediatek,mt8127")) {
 		/* turn on GPT6 which ungates arch timer clocks */
 		gpt_base = ioremap(GPT6_CON_MT65xx, 0x04);
+		if (WARN_ON(!gpt_base))
+			goto out;
 
 		/* enable clock and set to free-run */
 		writel(GPT_ENABLE, gpt_base);
 		iounmap(gpt_base);
 	}
 
+out:
 	of_clk_init(NULL);
 	timer_probe();
 };
-- 
2.43.0


