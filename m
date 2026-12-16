Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A125606A321
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 17:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gI2G7r9K;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oL2zYZ6v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=inNCy1s9iM0jC+FmkCAL54AYYty3bH63bO6/hKi6YaU=; b=gI2G7r9KohqtG0
	WuzyF1dNFV8H1RjyBKbEU3SFBKPnBRGoOBCFYocSHeA2J10hldeUD36ySAqSaLN3MGW68o11P9xoH
	nhE3UnBrPY4IynS0cKq8cwcrcQnKGHEcn+hz3NuilVvcs9aD+SNz0zJVIx2Nug88qpkrDM98LCCwc
	zdooZiSfrnZ531ipaQXrJxjgI5dolts47ieWRmS2V+cBqnLaRgo0G8mziWeNJZOs5eGx85xcx2TMN
	zzzu3C7KCmnbRUEaGpENleIzNQRxqdjk4X8lOhZoyKooN5eTn/S68dWtLAB9pWopfT+BYOeFL1JQu
	xGT6/nDKVc99vcVuk0pA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdswX-0000000Eec6-3O7e;
	Wed, 16 Dec 2026 17:37:33 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdswQ-0000000EeXl-2fCl
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 17:37:29 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-38a456f1491so6175242eec.1
        for <linux-mediatek@lists.infradead.org>; Wed, 16 Dec 2026 09:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442646; x=1798047446; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=inNCy1s9iM0jC+FmkCAL54AYYty3bH63bO6/hKi6YaU=;
        b=oL2zYZ6vh28aDxPN8K5bldgPK2nmwaWPA7RJvfmp6Nx6Gc7/kBAWIQZ7gmfxyhQLkS
         oXQ2LwNjf0y42lfMjMGQ1lAyq8ce3x8r3GX+3zVhgZj3B9PD+k5eO489dTxtfqS001j3
         Qr2DD4yZzpGE8zhp8EyQBLFH4w1Ac0e73FXrdS1zrUV+TvZ1WoVJHGy3tzdHO63/aXjf
         HRs56nXqWKoUEUJZl4Rj+AHWjqwLcmICJXwmoqfgSAimzmUrCZYfgId6Ssw/TrO3rAG6
         kvoGFQCp/oJop1iZ0+34ehDaVQljTM+gJHjfDoZJStlXeD1Rct8ZrrQlRVFGfn5c3uXS
         38zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442646; x=1798047446;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=inNCy1s9iM0jC+FmkCAL54AYYty3bH63bO6/hKi6YaU=;
        b=Y3EeWOPBRf9AzCmDJYGAdhn1zMWr0aqjQsEaTifKWtu6WnoDcO2ZYqKqAtneCgQ0lG
         DEnCqrv2ntYhpeWjkCATUpg34oHCtUJZ//mkrcaQwplrDDFMV/ahw9VLsSDGZywP0r7w
         /dlNnWeVhPSBaUc3zhycSc6CQVpFDw2tpuhVusiubJse6LCF+xqaR/dPJpJDC1MtAqFI
         bUiOvsTe/xzFYQM931FCaefR70xU1jeb3VojnDWWXSufdV8nfswg+H4Mh59N5ZXjFcz5
         Dot+vLHcINUV2PacgM2iud3MuB0MYqzYMn7saawlLfPiPmt5Pl17YDjIk3DapqM9b8Wt
         mp9A==
X-Forwarded-Encrypted: i=1; AL+hErHGa2KEqcX9J38wE/asmzKCfsDObQ+DT519t1+AgGOlmIOslagLxb4zCSUii7t/3IzBbHHx8YccebvCAZQHPA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHXF3Ed6Ch/b7eSJn7SpvpuoeO4oSeq/7hvbCKW/oaZMFYj28Ip
	folBygwwQrgCtJ7D6RHT1QJxG474UtptE5kYdhGekeN1hmfahVSind8P
X-Gm-Gg: AZFdTZcXPfFPOWNbzMfjKtExj4hpPQyg8MLyXjnClYX9NmsgIeXp34IYBY1UUHGYp3K
	YaHvro6khayFp663xnnZYJqZMDzFOWOWHa7EMC86XpkWALabYwOFYt9WQrjDTkYUaj/3NkTglXh
	AuHYMwmYNiQS6XIR1SgkdvsEBgfnxmN28oTFo9WaO20kwQX4Ig8UW2REyikh2GK+yynL0uzDCkw
	L6rspPDN10fTVY5lfXsWcq/Jt44Qcn01jz+b1fTDcYZWV93NP6mxSxqWO2dBjaOit0vd+jYGFYf
	bb+iBUTA4KH1mhzAGEgUD/8VRFayNYzsZNand6uNLBTJ7PYqU9Wel8Xr+BB0k4wRSQyhM8FFxXx
	axRyNLCnsOf28RmgI/rCr/9y21mf+FyoQcZuy/zp4GHkLctOwbhdVkD1z9cT9NWbXc0uASDLseu
	Z5pqWAU7djXUIDnfU5JAF7lLyXoFvj/g4dC4eJPP0Q4PClBEEb+zaJl0J4bUt/q/6yM12dI9//Y
	xFSr7SI1SDtMvCxc4QhRcTxn+yK8JaZ8fA6cfX7VSZ/YzTeoSSsKWcyndx9Jd0DKAxfo6KKFsHA
	lMahyNwHj8bIzb+ufGjXQjX02seLa06s9901cH0DeLVH/rPUDfDRexFFwLfaCVWfC04ZHaSs3q0
	4KX3TonL0DEHSDArHq0xyDs1WjwEEMA==
X-Received: by 2002:a05:7300:6da2:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-38a5460dfb5mr5061692eec.14.1797442645539;
        Wed, 16 Dec 2026 09:37:25 -0800 (PST)
Received: from LAPTOP-7QFHI5BH.localdomain (p1188144-ipoe.ipoe.ocn.ne.jp. [122.26.33.143])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm12239515c88.1.2026.12.16.09.37.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:37:25 -0800 (PST)
From: Minase Ray <nemu1.2500.o.o@gmail.com>
Date: Thu, 17 Dec 2026 02:37:19 +0900
Subject: [PATCH 1/3] dt-bindings: pinctrl: mediatek,mt7981: Fix names of
 wm_aice groups
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-mt7981-wm-aice-v1-1-f98ec6b99943@gmail.com>
References: <20261217-mt7981-wm-aice-v1-0-f98ec6b99943@gmail.com>
In-Reply-To: <20261217-mt7981-wm-aice-v1-0-f98ec6b99943@gmail.com>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Daniel Golle <daniel@makrotopia.org>, Sean Wang <sean.wang@kernel.org>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Minase Ray <nemu1.2500.o.o@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797442639; l=1671;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=l9m2SZ51l3NHQsS/adFjGyo2tS6FZ+paO6Ecl24boiM=;
 b=dw8+EcgsJ70PstIYDkV0NWYIOPSjzbXbD4l5UhhPDi+x7CFAvvZksvQbV9RiM0owufaNX4MSa
 2/amEuD5HX+BMvqwzd4hB4EUqZtrljZX5faZo0a2nbRHp4Jp379J785
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_093726_784214_28D63D38 
X-CRM114-Status: GOOD (  13.61  )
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

The table in the description lists the groups wm_aice1 and wm_aice2, and
the driver registers them under these names. The schema however only
allows wm_aice1_1 and wm_aice1_2, which do not exist.

Use the names from the table. The old names never worked, because the
driver cannot find a group with such a name, and no devicetree in the
kernel uses them.

The driver's function list also contains the same wrong names. That is
fixed by a separate patch in this series, so these groups cannot be
used until both changes are applied.

Found by code inspection with the help of Claude Code, which also
drafted the fix and this message. Tested with dt_binding_check, not on
hardware.

Fixes: d4059de43328 ("dt-bindings: pinctrl: add bindings for MT7981 SoC")
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
 Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml
index 74d52a741..eddbd73f1 100644
--- a/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml
@@ -176,7 +176,7 @@ patternProperties:
             then:
               properties:
                 groups:
-                  enum: [wa_aice1, wa_aice2, wm_aice1_1, wa_aice3, wm_aice1_2]
+                  enum: [wa_aice1, wa_aice2, wm_aice1, wa_aice3, wm_aice2]
           - if:
               properties:
                 function:

-- 
2.53.0


